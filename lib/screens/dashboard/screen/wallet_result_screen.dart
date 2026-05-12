import 'package:aura_pos/utils/colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

enum TransactionType { addition, withdrawal }

class WalletResultScreen extends StatelessWidget {
  final double amount;
  final bool isSuccess;
  final TransactionType type;

  const WalletResultScreen({
    super.key,
    required this.amount,
    required this.isSuccess,
    required this.type,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: scaffoldColorLight,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 40.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _buildStatusIcon(),
              const SizedBox(height: 32),
              Text(
                isSuccess ? (type == TransactionType.addition ? "Money Added!" : "Withdrawal Initiated!") : "Transaction Failed",
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: textPrimaryLightColor),
              ),
              const SizedBox(height: 12),
              Text(
                isSuccess
                    ? (type == TransactionType.addition
                        ? "Your wallet balance has been successfully updated."
                        : "Your funds are on the way to your bank account.")
                    : "Something went wrong. Please try again later.",
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 16, color: textSecondaryLightColor),
              ),
              const SizedBox(height: 48),
              _buildTransactionCard(),
              const SizedBox(height: 64),
              _buildDoneButton(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStatusIcon() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: isSuccess ? Colors.green.withOpacity(0.1) : Colors.red.withOpacity(0.1),
        shape: BoxShape.circle,
      ),
      child: Icon(
        isSuccess ? Icons.check_circle_outline : Icons.error_outline,
        color: isSuccess ? Colors.green : Colors.red,
        size: 80,
      ),
    );
  }

  Widget _buildTransactionCard() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: borderColor),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 10, offset: const Offset(0, 4)),
        ],
      ),
      child: Column(
        children: [
          _buildRow("Transaction ID", "#AuraWP-8${DateTime.now().millisecond}X"),
          const Divider(height: 32),
          _buildRow("Amount", "£${amount.toStringAsFixed(2)}", isBold: true),
          const Divider(height: 32),
          _buildRow("Status", isSuccess ? "Successful" : "Failed"),
          const Divider(height: 32),
          _buildRow("Date", "12 April 2024"),
        ],
      ),
    );
  }

  Widget _buildRow(String label, String value, {bool isBold = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: const TextStyle(color: textSecondaryLightColor, fontSize: 13)),
        Text(value, style: TextStyle(fontWeight: isBold ? FontWeight.bold : FontWeight.w500, fontSize: isBold ? 18 : 14)),
      ],
    );
  }

  Widget _buildDoneButton() {
    return ElevatedButton(
      onPressed: () => Get.back(),
      style: ElevatedButton.styleFrom(
        backgroundColor: primaryColor,
        foregroundColor: Colors.white,
        minimumSize: const Size(double.infinity, 60),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
      child: const Text("Back to Wallet", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
    );
  }
}
