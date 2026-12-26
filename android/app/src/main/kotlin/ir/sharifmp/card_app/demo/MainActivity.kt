package ir.sharifmp.card_app.demo

import android.content.ContentValues
import android.content.Context
import android.content.Intent
import android.content.pm.PackageManager
import android.database.sqlite.SQLiteDatabase
import android.database.sqlite.SQLiteOpenHelper
import android.nfc.NfcAdapter
import io.flutter.embedding.android.FlutterFragmentActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel
import java.security.SecureRandom

class MainActivity: FlutterFragmentActivity() {
    private val databaseChannel = "card_app/database"
    private val nfcChannel = "card_app/nfc"
    private val bankingAppsChannel = "card_app/banking_apps"
    private val secureKeyChannel = "card_app/secure_key"
    private lateinit var databaseHelper: CardDatabaseHelper

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)

        databaseHelper = CardDatabaseHelper(this)

        MethodChannel(
            flutterEngine.dartExecutor.binaryMessenger,
            databaseChannel
        ).setMethodCallHandler { call, result ->
            when (call.method) {
                "getCards" -> {
                    result.success(databaseHelper.getCards())
                }

                "insertCard" -> {
                    val id = databaseHelper.insertCard(
                        bankName = call.argument<String>("bankName") ?: "",
                        cardHolderName = call.argument<String>("cardHolderName") ?: "",
                        cardNumber = call.argument<String>("cardNumber") ?: "",
                        cvv2 = call.argument<String>("cvv2") ?: "",
                        expireMonth = call.argument<String>("expireMonth") ?: "",
                        expireYear = call.argument<String>("expireYear") ?: "",
                        note = call.argument<String>("note") ?: "",
                        createdAt = call.argument<String>("createdAt") ?: "",
                        updatedAt = call.argument<String>("updatedAt") ?: ""
                    )

                    result.success(id)
                }

                "updateCard" -> {
                    val idNumber = call.argument<Number>("id")
                    val id = idNumber?.toInt() ?: 0

                    val success = databaseHelper.updateCard(
                        id = id,
                        bankName = call.argument<String>("bankName") ?: "",
                        cardHolderName = call.argument<String>("cardHolderName") ?: "",
                        cardNumber = call.argument<String>("cardNumber") ?: "",
                        cvv2 = call.argument<String>("cvv2") ?: "",
                        expireMonth = call.argument<String>("expireMonth") ?: "",
                        expireYear = call.argument<String>("expireYear") ?: "",
                        note = call.argument<String>("note") ?: "",
                        createdAt = call.argument<String>("createdAt") ?: "",
                        updatedAt = call.argument<String>("updatedAt") ?: ""
                    )

                    result.success(success)
                }

                "deleteCard" -> {
                    val idNumber = call.argument<Number>("id")
                    val id = idNumber?.toInt() ?: 0

                    val success = databaseHelper.deleteCard(id)

                    result.success(success)
                }

                else -> {
                    result.notImplemented()
                }
            }
        }

        MethodChannel(
            flutterEngine.dartExecutor.binaryMessenger,
            nfcChannel
        ).setMethodCallHandler { call, result ->
            when (call.method) {
                "checkNfcStatus" -> {
                    result.success(getNfcStatus())
                }

                "startNfcScan" -> {
                    result.success(getNfcStatus())
                }

                else -> {
                    result.notImplemented()
                }
            }
        }

        MethodChannel(
            flutterEngine.dartExecutor.binaryMessenger,
            bankingAppsChannel
        ).setMethodCallHandler { call, result ->
            when (call.method) {
                "getInstalledBankingApps" -> {
                    result.success(getBankingApps())
                }

                "openBankingApp" -> {
                    val packageName = call.argument<String>("packageName") ?: ""
                    result.success(openBankingApp(packageName))
                }

                else -> {
                    result.notImplemented()
                }
            }
        }

        MethodChannel(
            flutterEngine.dartExecutor.binaryMessenger,
            secureKeyChannel
        ).setMethodCallHandler { call, result ->
            when (call.method) {
                "getEncryptionKey" -> {
                    result.success(getEncryptionKey())
                }

                else -> {
                    result.notImplemented()
                }
            }
        }
    }

    private fun getNfcStatus(): HashMap<String, Any> {
        val data = HashMap<String, Any>()

        val adapter = NfcAdapter.getDefaultAdapter(this)

        if (adapter == null) {
            data["available"] = false
            data["enabled"] = false
            data["message"] = "این دستگاه از NFC پشتیبانی نمی‌کند."
            data["tagId"] = ""
            data["technologies"] = ""
            return data
        }

        if (!adapter.isEnabled) {
            data["available"] = true
            data["enabled"] = false
            data["message"] = "NFC روی دستگاه وجود دارد ولی خاموش است."
            data["tagId"] = ""
            data["technologies"] = ""
            return data
        }

        data["available"] = true
        data["enabled"] = true
        data["message"] = "NFC فعال است. برای تست واقعی باید برنامه روی گوشی دارای NFC اجرا شود."
        data["tagId"] = "Waiting for tag"
        data["technologies"] = "NfcA, NfcB, IsoDep"

        return data
    }

    private fun getEncryptionKey(): String {
        val preferences = getSharedPreferences(
            "card_secure_storage",
            Context.MODE_PRIVATE
        )

        val savedKey = preferences.getString("encryption_key", null)

        if (savedKey != null && savedKey.length == 32) {
            return savedKey
        }

        val characters =
            "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789"

        val random = SecureRandom()
        val builder = StringBuilder()

        for (i in 0 until 32) {
            val index = random.nextInt(characters.length)
            builder.append(characters[index])
        }

        val newKey = builder.toString()

        preferences.edit()
            .putString("encryption_key", newKey)
            .apply()

        return newKey
    }

    private fun getBankingApps(): ArrayList<HashMap<String, Any>> {
        val items = ArrayList<HashMap<String, Any>>()

        val packages = listOf(
            Pair("همراه بانک ملت", "ir.bankmellat.mobile"),
            Pair("بام بانک ملی", "com.sadadpsp.eva"),
            Pair("همراه بانک پاسارگاد", "com.pasargad.bpi.mobilebank"),
            Pair("همراه بانک صادرات", "ir.bsi.mobilebanking"),
            Pair("همراه بانک سامان", "com.sb24.android"),
            Pair("تست مرورگر Chrome", "com.android.chrome"),
        )

        for (item in packages) {
            val app = HashMap<String, Any>()
            val installed = isPackageInstalled(item.second)

            app["name"] = item.first
            app["packageName"] = item.second
            app["installed"] = installed

            items.add(app)
        }

        return items
    }

    private fun isPackageInstalled(packageName: String): Boolean {
        return try {
            packageManager.getPackageInfo(packageName, 0)
            true
        } catch (error: PackageManager.NameNotFoundException) {
            false
        }
    }

    private fun openBankingApp(packageName: String): Boolean {
        return try {
            val intent = packageManager.getLaunchIntentForPackage(packageName)

            if (intent != null) {
                intent.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)
                startActivity(intent)
                true
            } else {
                false
            }
        } catch (error: Exception) {
            false
        }
    }
}

class CardDatabaseHelper(context: Context) :
    SQLiteOpenHelper(context, "encrypted_cards.db", null, 2) {

    override fun onCreate(db: SQLiteDatabase) {
        db.execSQL(
            """
            CREATE TABLE cards (
                id INTEGER PRIMARY KEY AUTOINCREMENT,
                bankName TEXT,
                cardHolderName TEXT,
                cardNumber TEXT,
                cvv2 TEXT,
                expireMonth TEXT,
                expireYear TEXT,
                note TEXT,
                createdAt TEXT,
                updatedAt TEXT
            )
            """.trimIndent()
        )
    }

    override fun onUpgrade(
        db: SQLiteDatabase,
        oldVersion: Int,
        newVersion: Int
    ) {
        if (oldVersion < 2) {
            db.execSQL("ALTER TABLE cards ADD COLUMN updatedAt TEXT")
        }
    }

    fun getCards(): ArrayList<HashMap<String, Any?>> {
        val cards = ArrayList<HashMap<String, Any?>>()
        val db = readableDatabase

        val cursor = db.rawQuery(
            "SELECT * FROM cards ORDER BY id DESC",
            null
        )

        while (cursor.moveToNext()) {
            val card = HashMap<String, Any?>()

            card["id"] = cursor.getInt(cursor.getColumnIndexOrThrow("id"))
            card["bankName"] =
                cursor.getString(cursor.getColumnIndexOrThrow("bankName")) ?: ""
            card["cardHolderName"] =
                cursor.getString(cursor.getColumnIndexOrThrow("cardHolderName")) ?: ""
            card["cardNumber"] =
                cursor.getString(cursor.getColumnIndexOrThrow("cardNumber")) ?: ""
            card["cvv2"] =
                cursor.getString(cursor.getColumnIndexOrThrow("cvv2")) ?: ""
            card["expireMonth"] =
                cursor.getString(cursor.getColumnIndexOrThrow("expireMonth")) ?: ""
            card["expireYear"] =
                cursor.getString(cursor.getColumnIndexOrThrow("expireYear")) ?: ""
            card["note"] =
                cursor.getString(cursor.getColumnIndexOrThrow("note")) ?: ""
            card["createdAt"] =
                cursor.getString(cursor.getColumnIndexOrThrow("createdAt")) ?: ""
            card["updatedAt"] =
                cursor.getString(cursor.getColumnIndexOrThrow("updatedAt")) ?: ""

            cards.add(card)
        }

        cursor.close()

        return cards
    }

    fun insertCard(
        bankName: String,
        cardHolderName: String,
        cardNumber: String,
        cvv2: String,
        expireMonth: String,
        expireYear: String,
        note: String,
        createdAt: String,
        updatedAt: String
    ): Int {
        val db = writableDatabase

        val values = ContentValues()
        values.put("bankName", bankName)
        values.put("cardHolderName", cardHolderName)
        values.put("cardNumber", cardNumber)
        values.put("cvv2", cvv2)
        values.put("expireMonth", expireMonth)
        values.put("expireYear", expireYear)
        values.put("note", note)
        values.put("createdAt", createdAt)
        values.put("updatedAt", updatedAt)

        val id = db.insert("cards", null, values)

        return id.toInt()
    }

    fun updateCard(
        id: Int,
        bankName: String,
        cardHolderName: String,
        cardNumber: String,
        cvv2: String,
        expireMonth: String,
        expireYear: String,
        note: String,
        createdAt: String,
        updatedAt: String
    ): Boolean {
        val db = writableDatabase

        val values = ContentValues()
        values.put("bankName", bankName)
        values.put("cardHolderName", cardHolderName)
        values.put("cardNumber", cardNumber)
        values.put("cvv2", cvv2)
        values.put("expireMonth", expireMonth)
        values.put("expireYear", expireYear)
        values.put("note", note)
        values.put("createdAt", createdAt)
        values.put("updatedAt", updatedAt)

        val count = db.update(
            "cards",
            values,
            "id = ?",
            arrayOf(id.toString())
        )

        return count > 0
    }

    fun deleteCard(id: Int): Boolean {
        val db = writableDatabase

        val count = db.delete(
            "cards",
            "id = ?",
            arrayOf(id.toString())
        )

        return count > 0
    }
}