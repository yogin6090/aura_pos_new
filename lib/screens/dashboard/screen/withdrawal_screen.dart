import 'package:aura_pos/screens/dashboard/controller/profile_controller.dart';
import 'package:aura_pos/screens/dashboard/screen/wallet_result_screen.dart';
import 'package:aura_pos/utils/colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class WithdrawalScreen extends StatefulWidget {
  const WithdrawalScreen({super.key});

  @override
  State<WithdrawalScreen> createState() => _WithdrawalScreenState();
}

class _WithdrawalScreenState extends State<WithdrawalScreen> {
  final TextEditingController _amountController = TextEditingController();
  final TextEditingController _accountNameController = TextEditingController(text: "Jonathan Doe");
  final TextEditingController _accountNumberController = TextEditingController();
  final TextEditingController _sortCodeController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<ProfileController>();

    return Scaffold(
      backgroundColor: scaffoldColorLight,
      appBar: AppBar(
        title: const Text("Withdraw Money", style: TextStyle(color: textPrimaryLightColor, fontWeight: FontWeight.bold)),
        backgroundColor: scaffoldColorLight,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: textPrimaryLightColor, size: 20),
          onPressed: () => Get.back(),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildBalanceInfo(controller),
              const SizedBox(height: 32),
              const Text("Withdrawal Amount", style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: textSecondaryLightColor)),
              const SizedBox(height: 12),
              _buildAmountInput(),
              const SizedBox(height: 32),
              const Text("Bank Details", style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: textSecondaryLightColor)),
              const SizedBox(height: 16),
              _buildBankForm(),
              const SizedBox(height: 64),
              _buildWithdrawButton(controller),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBalanceInfo(ProfileController controller) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFFF8FAFC),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: borderColor),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Text("Available Balance", style: TextStyle(color: textSecondaryLightColor, fontWeight: FontWeight.w500)),
          Obx(() => Text(
                controller.walletBalance,
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: primaryColor),
              )),
        ],
      ),
    );
  }

  Widget _buildAmountInput() {
    return TextField(
      controller: _amountController,
      keyboardType: const TextInputType.numberWithOptions(decimal: true),
      style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
      decoration: InputDecoration(
        prefixText: "£ ",
        hintText: "0.00",
        contentPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: const BorderSide(color: borderColor)),
        enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: const BorderSide(color: borderColor)),
        focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: const BorderSide(color: primaryColor)),
      ),
    );
  }

  Widget _buildBankForm() {
    return Column(
      children: [
        _buildTextField("Account Holder Name", _accountNameController, "e.g. Jonathan Doe"),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(flex: 2, child: _buildTextField("Account Number", _accountNumberController, "8 digits")),
            const SizedBox(width: 16),
            Expanded(flex: 1, child: _buildTextField("Sort Code", _sortCodeController, "00-00-00")),
          ],
        ),
      ],
    );
  }

  Widget _buildTextField(String label, TextEditingController controller, String hint) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontSize: 12, color: textSecondaryLightColor, fontWeight: FontWeight.w500)),
        const SizedBox(height: 8),
        TextField(
          controller: controller,
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: TextStyle(color: Colors.grey[400], fontSize: 14),
            contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: borderColor)),
            enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: borderColor)),
            focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: primaryColor)),
          ),
        ),
      ],
    );
  }

  Widget _buildWithdrawButton(ProfileController controller) {
    return ElevatedButton(
      onPressed: () {
        final amount = double.tryParse(_amountController.text) ?? 0.0;
        if (amount > 0 && amount <= controller.walletBalanceValue.value) {
          controller.withdrawMoney(amount);
          Get.off(() => WalletResultScreen(
                amount: amount,
                isSuccess: true,
                type: TransactionType.withdrawal,
              ));
        } else if (amount > controller.walletBalanceValue.value) {
          Get.snackbar("Insufficient Funds", "You don't have enough balance for this withdrawal.",
              backgroundColor: Colors.redAccent, colorText: Colors.white, snackPosition: SnackPosition.BOTTOM);
        }
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.black87,
        foregroundColor: Colors.white,
        minimumSize: const Size(double.infinity, 64),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      ),
      child: const Text("Confirm Withdrawal", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
    );
  }
}
