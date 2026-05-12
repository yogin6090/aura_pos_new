import 'package:aura_pos/locale/base_language.dart';
import 'package:aura_pos/screens/dashboard/controller/profile_controller.dart';
import 'package:aura_pos/screens/dashboard/screen/add_money_screen.dart';
import 'package:aura_pos/screens/dashboard/screen/withdrawal_screen.dart';
import 'package:aura_pos/utils/colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class WalletScreen extends StatelessWidget {
  const WalletScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<ProfileController>();

    return Scaffold(
      backgroundColor: scaffoldColorLight,
      appBar: AppBar(
        title: Text(
          BaseLanguage.of(context).lblWallet,
          style: const TextStyle(color: textPrimaryLightColor, fontWeight: FontWeight.bold),
        ),
        backgroundColor: scaffoldColorLight,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: textPrimaryLightColor, size: 20),
          onPressed: () => Get.back(),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 16),
            _buildBalanceCard(context, controller),
            const SizedBox(height: 32),
            _buildQuickActions(context),
            const SizedBox(height: 32),
            _buildTransactionsHeader(context),
            _buildTransactionList(context),
          ],
        ),
      ),
    );
  }

  Widget _buildBalanceCard(BuildContext context, ProfileController controller) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 24),
      padding: const EdgeInsets.all(32),
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [primaryColor, Color(0xFFE6914F)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: primaryColor.withOpacity(0.3),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            BaseLanguage.of(context).lblLoyaltyBalance.toUpperCase(),
            style: TextStyle(
              color: Colors.white.withOpacity(0.8),
              fontSize: 12,
              fontWeight: FontWeight.bold,
              letterSpacing: 1.5,
            ),
          ),
          const SizedBox(height: 8),
          Obx(() => Text(
            controller.walletBalance,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 36,
              fontWeight: FontWeight.bold,
            ),
          )),
          const SizedBox(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Aura POS Elite Member".toUpperCase(),
                style: TextStyle(
                  color: Colors.white.withOpacity(0.6),
                  fontSize: 10,
                  fontWeight: FontWeight.w500,
                  letterSpacing: 1,
                ),
              ),
              const Icon(Icons.credit_card, color: Colors.white, size: 20),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildQuickActions(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _buildActionItem(
            context,
            Icons.add_circle_outline,
            "Add Money",
            onTap: () => Get.to(() => const AddMoneyScreen()),
          ),
          _buildActionItem(
            context,
            Icons.account_balance_wallet_outlined,
            "Withdrawal",
            onTap: () => Get.to(() => const WithdrawalScreen()),
          ),
          _buildActionItem(context, Icons.history, "History"),
        ],
      ),
    );
  }

  Widget _buildActionItem(BuildContext context, IconData icon, String label, {VoidCallback? onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: primaryColor.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: primaryColor, size: 24),
          ),
          const SizedBox(height: 8),
          Text(
            label,
            style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500, color: textSecondaryLightColor),
          ),
        ],
      ),
    );
  }

  Widget _buildTransactionsHeader(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Text(
            "Recent Transactions",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: textPrimaryLightColor),
          ),
          Text(
            "View All",
            style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: primaryColor),
          ),
        ],
      ),
    );
  }

  Widget _buildTransactionList(BuildContext context) {
    return ListView.separated(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: 5,
      separatorBuilder: (context, index) => const Divider(height: 1),
      itemBuilder: (context, index) {
        final List<Map<String, dynamic>> items = [
          {"name": "The Ivy Reservation", "date": "12 Mar 2024", "amount": "-£24.00", "status": "Completed"},
          {"name": "Wallet Top-up", "date": "10 Mar 2024", "amount": "+£50.00", "status": "Completed"},
          {"name": "Gordon Ramsay Dine", "date": "08 Mar 2024", "amount": "-£86.50", "status": "Completed"},
          {"name": "Aura Rewards Bonus", "date": "05 Mar 2024", "amount": "+£10.00", "status": "Completed"},
          {"name": "The Ritz London", "date": "01 Mar 2024", "amount": "-£124.00", "status": "Completed"},
        ];
        final item = items[index];
        final isCredit = item["amount"].toString().startsWith("+");

        return Container(
          padding: const EdgeInsets.symmetric(vertical: 16),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: isCredit ? Colors.green.withOpacity(0.1) : Colors.orange.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  isCredit ? Icons.arrow_downward : Icons.restaurant,
                  color: isCredit ? Colors.green : Colors.orange,
                  size: 20,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item["name"],
                      style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: textPrimaryLightColor),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      item["date"],
                      style: const TextStyle(fontSize: 12, color: textSecondaryLightColor),
                    ),
                  ],
                ),
              ),
              Text(
                item["amount"],
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                  color: isCredit ? Colors.green : textPrimaryLightColor,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
