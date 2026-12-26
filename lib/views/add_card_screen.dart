import 'package:flutter/material.dart';

import '../models/bank_card.dart';
import '../services/service_locator.dart';
import '../utils/app_colors.dart';

class AddCardScreen extends StatefulWidget {
  AddCardScreen({super.key});

  @override
  State<AddCardScreen> createState() {
    return _AddCardScreenState();
  }
}

class _AddCardScreenState extends State<AddCardScreen> {
  TextEditingController bankNameController = TextEditingController();
  TextEditingController holderNameController = TextEditingController();
  TextEditingController cardNumberController = TextEditingController();
  TextEditingController cvv2Controller = TextEditingController();
  TextEditingController expireMonthController = TextEditingController();
  TextEditingController expireYearController = TextEditingController();
  TextEditingController noteController = TextEditingController();

  bool saving = false;
  bool isEditMode = false;
  BankCard? editingCard;
  bool initialized = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    if (!initialized) {
      Object? args = ModalRoute.of(context)?.settings.arguments;

      if (args is BankCard) {
        isEditMode = true;
        editingCard = args;

        bankNameController.text = args.bankName;
        holderNameController.text = args.cardHolderName;
        cardNumberController.text = args.cardNumber;
        cvv2Controller.text = args.cvv2;
        expireMonthController.text = args.expireMonth;
        expireYearController.text = args.expireYear;
        noteController.text = args.note;
      }

      initialized = true;
    }
  }

  @override
  void dispose() {
    bankNameController.dispose();
    holderNameController.dispose();
    cardNumberController.dispose();
    cvv2Controller.dispose();
    expireMonthController.dispose();
    expireYearController.dispose();
    noteController.dispose();

    super.dispose();
  }

  bool isValid() {
    if (bankNameController.text.trim().isEmpty) {
      showMessage('نام بانک را وارد کنید.');
      return false;
    }

    if (holderNameController.text.trim().isEmpty) {
      showMessage('نام صاحب کارت را وارد کنید.');
      return false;
    }

    if (cardNumberController.text.trim().length < 16) {
      showMessage('شماره کارت باید ۱۶ رقم باشد.');
      return false;
    }

    if (cvv2Controller.text.trim().isEmpty) {
      showMessage('CVV2 را وارد کنید.');
      return false;
    }

    if (expireMonthController.text.trim().isEmpty ||
        expireYearController.text.trim().isEmpty) {
      showMessage('تاریخ انقضا را کامل وارد کنید.');
      return false;
    }

    return true;
  }

  void showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          message,
          textDirection: TextDirection.rtl,
        ),
      ),
    );
  }

  Future<void> saveCard() async {
    if (!isValid()) {
      return;
    }

    setState(() {
      saving = true;
    });

    String now = DateTime.now().toString();

    BankCard card = BankCard(
      id: editingCard?.id,
      bankName: bankNameController.text.trim(),
      cardHolderName: holderNameController.text.trim(),
      cardNumber: cardNumberController.text.trim(),
      cvv2: cvv2Controller.text.trim(),
      expireMonth: expireMonthController.text.trim(),
      expireYear: expireYearController.text.trim(),
      note: noteController.text.trim(),
      createdAt: editingCard?.createdAt ?? now,
      updatedAt: now,
    );

    if (isEditMode) {
      await ServiceLocator.cardPresenter.updateCard(card);
    } else {
      await ServiceLocator.cardPresenter.addCard(card);
    }

    if (mounted) {
      Navigator.pop(context, true);
    }
  }

  Widget buildTextField({
    required String label,
    required TextEditingController controller,
    required IconData icon,
    TextInputType keyboardType = TextInputType.text,
    int maxLines = 1,
  }) {
    return Container(
      margin: EdgeInsets.only(bottom: 14),
      child: TextField(
        controller: controller,
        keyboardType: keyboardType,
        maxLines: maxLines,
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: Icon(icon),
          filled: true,
          fillColor: Colors.white,
          labelStyle: TextStyle(
            color: AppColors.textGrey,
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(18),
            borderSide: BorderSide.none,
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(18),
            borderSide: BorderSide(
              color: AppColors.primary,
              width: 1.4,
            ),
          ),
        ),
      ),
    );
  }

  Widget buildExpireFields() {
    return Row(
      children: [
        Expanded(
          child: buildTextField(
            label: 'ماه انقضا',
            controller: expireMonthController,
            icon: Icons.calendar_month,
            keyboardType: TextInputType.number,
          ),
        ),
        SizedBox(width: 12),
        Expanded(
          child: buildTextField(
            label: 'سال انقضا',
            controller: expireYearController,
            icon: Icons.date_range,
            keyboardType: TextInputType.number,
          ),
        ),
      ],
    );
  }

  Widget buildSecurityInfo() {
    return Container(
      width: double.infinity,
      margin: EdgeInsets.only(bottom: 18),
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.primaryLight,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          Icon(
            Icons.lock,
            color: AppColors.primary,
          ),
          SizedBox(width: 12),
          Expanded(
            child: Text(
              'شماره کارت، CVV2 و یادداشت قبل از ذخیره رمزنگاری می‌شوند.',
              style: TextStyle(
                color: AppColors.primaryDark,
                fontSize: 13,
                height: 1.5,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget buildSaveButton() {
    return SizedBox(
      width: double.infinity,
      height: 52,
      child: ElevatedButton(
        onPressed: saving
            ? null
            : () {
                saveCard();
              },
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
        child: saving
            ? SizedBox(
                width: 22,
                height: 22,
                child: CircularProgressIndicator(
                  color: Colors.white,
                  strokeWidth: 2,
                ),
              )
            : Text(
                isEditMode ? 'ذخیره تغییرات' : 'ذخیره کارت',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                ),
              ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    String title = isEditMode ? 'ویرایش کارت' : 'افزودن کارت جدید';

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: AppColors.background,
        appBar: AppBar(
          title: Text(title),
        ),
        body: SingleChildScrollView(
          padding: EdgeInsets.all(18),
          child: Column(
            children: [
              buildSecurityInfo(),
              buildTextField(
                label: 'نام بانک',
                controller: bankNameController,
                icon: Icons.account_balance,
              ),
              buildTextField(
                label: 'نام صاحب کارت',
                controller: holderNameController,
                icon: Icons.person,
              ),
              buildTextField(
                label: 'شماره کارت',
                controller: cardNumberController,
                icon: Icons.credit_card,
                keyboardType: TextInputType.number,
              ),
              buildTextField(
                label: 'CVV2',
                controller: cvv2Controller,
                icon: Icons.password,
                keyboardType: TextInputType.number,
              ),
              buildExpireFields(),
              buildTextField(
                label: 'یادداشت',
                controller: noteController,
                icon: Icons.note,
                maxLines: 3,
              ),
              SizedBox(height: 8),
              buildSaveButton(),
            ],
          ),
        ),
      ),
    );
  }
}
