import 'package:aura_pos/screens/dashboard/controller/profile_controller.dart';
import 'package:aura_pos/screens/dashboard/screen/wallet_result_screen.dart';
import 'package:aura_pos/utils/colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AddMoneyScreen extends StatefulWidget {
  const AddMoneyScreen({super.key});

  @override
  State<AddMoneyScreen> createState() => _AddMoneyScreenState();
}

class _AddMoneyScreenState extends State<AddMoneyScreen> {
  final TextEditingController _amountController = TextEditingController(text: "50.00");
  String _selectedMethod = "Visa •••• 4242";

  final List<double> _presets = [10.0, 20.0, 50.0, 100.0];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: scaffoldColorLight,
      appBar: AppBar(
        title: const Text("Add Money", style: TextStyle(color: textPrimaryLightColor, fontWeight: FontWeight.bold)),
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
              const Text(
                "Enter Amount",
                style: TextStyle(fontSize: 14, color: textSecondaryLightColor, fontWeight: FontWeight.w500),
              ),
              const SizedBox(height: 16),
              _buildAmountInput(),
              const SizedBox(height: 24),
              _buildPresets(),
              const SizedBox(height: 48),
              const Text(
                "Payment Method",
                style: TextStyle(fontSize: 14, color: textSecondaryLightColor, fontWeight: FontWeight.w500),
              ),
              const SizedBox(height: 16),
              _buildPaymentMethodSelector(),
              const SizedBox(height: 64),
              _buildAddButton(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAmountInput() {
    return TextField(
      controller: _amountController,
      keyboardType: const TextInputType.numberWithOptions(decimal: true),
      style: const TextStyle(fontSize: 40, fontWeight: FontWeight.bold, color: textPrimaryLightColor),
      decoration: InputDecoration(
        prefixText: "£ ",
        prefixStyle: const TextStyle(fontSize: 40, fontWeight: FontWeight.bold, color: textPrimaryLightColor),
        border: InputBorder.none,
        hintText: "0.00",
        hintStyle: TextStyle(color: Colors.grey[300]),
      ),
    );
  }

  Widget _buildPresets() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: _presets.map((amount) {
        return GestureDetector(
          onTap: () => setState(() => _amountController.text = amount.toStringAsFixed(2)),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            decoration: BoxDecoration(
              color: _amountController.text == amount.toStringAsFixed(2) ? primaryColor : primaryColor.withOpacity(0.05),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              "£${amount.toInt()}",
              style: TextStyle(
                color: _amountController.text == amount.toStringAsFixed(2) ? Colors.white : primaryColor,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildPaymentMethodSelector() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: borderColor),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(color: const Color(0xFFF1F5F9), borderRadius: BorderRadius.circular(8)),
            child: const Icon(Icons.credit_card, color: Color(0xFF1E293B), size: 24),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(_selectedMethod, style: const TextStyle(fontWeight: FontWeight.bold, color: textPrimaryLightColor)),
                const Text("Exp: 12/26", style: TextStyle(fontSize: 12, color: textSecondaryLightColor)),
              ],
            ),
          ),
          const Icon(Icons.keyboard_arrow_down, color: textSecondaryLightColor),
        ],
      ),
    );
  }

  Widget _buildAddButton() {
    return ElevatedButton(
      onPressed: () {
        final amount = double.tryParse(_amountController.text) ?? 0.0;
        if (amount > 0) {
          Get.find<ProfileController>().addMoney(amount);
          Get.off(() => WalletResultScreen(
                amount: amount,
                isSuccess: true,
                type: TransactionType.addition,
              ));
        }
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: primaryColor,
        foregroundColor: Colors.white,
        minimumSize: const Size(double.infinity, 64),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        elevation: 8,
        shadowColor: primaryColor.withOpacity(0.4),
      ),
      child: const Text("Add Money Now", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
    );
  }
}
