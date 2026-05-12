import 'package:aura_pos/components/cached_image_widget.dart';
import 'package:aura_pos/components/logout_dialog.dart';
import 'package:aura_pos/locale/base_language.dart';
import 'package:aura_pos/screens/dashboard/controller/profile_controller.dart';
import 'package:aura_pos/screens/dashboard/screen/address_list_screen.dart';
import 'package:aura_pos/screens/dashboard/screen/buy_gift_card_screen.dart';
import 'package:aura_pos/screens/dashboard/screen/dietary_preferences_screen.dart';
import 'package:aura_pos/screens/dashboard/screen/feedback_history_screen.dart';
import 'package:aura_pos/screens/dashboard/screen/redeem_points_screen.dart';
import 'package:aura_pos/screens/dashboard/screen/refer_friend_screen.dart';
import 'package:aura_pos/screens/dashboard/screen/settings_screen.dart';
import 'package:aura_pos/screens/dashboard/screen/support_screen.dart';
import 'package:aura_pos/screens/dashboard/screen/wallet_screen.dart';
import 'package:aura_pos/screens/dashboard/screen/order_history_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ProfileFragment extends StatelessWidget {
  const ProfileFragment({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ProfileController());

    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 40),
            _buildProfileHeader(context, controller),
            const SizedBox(height: 24),
            _buildStats(context, controller),
            const SizedBox(height: 24),
            _buildSection(context, BaseLanguage.of(context).lblYourActivity),
            _buildMenuItem(context, Icons.receipt_long_outlined, BaseLanguage.of(context).lblMyOrders, color: Colors.orange, onTap: () => Get.to(() => const OrderHistoryScreen())),
            _buildMenuItem(context, Icons.location_on_outlined, BaseLanguage.of(context).lblMyAddresses, color: Colors.orange, onTap: () => Get.to(() => const AddressListScreen())),
            _buildMenuItem(context, Icons.star_outline, BaseLanguage.of(context).lblMyFeedback, color: Colors.orange, onTap: () => Get.to(() => const FeedbackHistoryScreen())),
            _buildMenuItem(context, Icons.card_giftcard, BaseLanguage.of(context).lblLoyaltyRewards, color: Colors.orange, onTap: () => Get.to(() => const RedeemPointsScreen())),
            _buildMenuItem(
              context,
              Icons.person_add_alt_1_outlined,
              BaseLanguage.of(context).lblReferAFriend,
              subtitle: BaseLanguage.of(context).lblTrackRewards,
              color: Colors.orange,
              onTap: () => Get.to(() => const ReferFriendScreen()),
            ),
            _buildSection(context, BaseLanguage.of(context).lblPreferences),
            _buildMenuItem(context, Icons.restaurant_menu, BaseLanguage.of(context).lblDietaryPreferences, color: Colors.orange, onTap: () => Get.to(() => const DietaryPreferencesScreen())),
            _buildMenuItem(context, Icons.bookmark_border, BaseLanguage.of(context).lblSavedTables, color: Colors.orange, onTap: () {}),
            _buildSection(context, BaseLanguage.of(context).lblFeedbackSettings),
            _buildMenuItem(context, Icons.card_giftcard, BaseLanguage.of(context).lblGiftCards, color: Colors.orange, onTap: () => Get.to(() => const BuyGiftCardScreen())),
            _buildMenuItem(context, Icons.trending_up, BaseLanguage.of(context).lblReferralTracking, color: Colors.orange, onTap: () {}),
            _buildMenuItem(context, Icons.payment, BaseLanguage.of(context).lblPaymentMethods, color: Colors.orange, onTap: () {}),
            _buildMenuItem(context, Icons.headset_mic_outlined, BaseLanguage.of(context).lblHelpSupport, color: Colors.orange, onTap: () => Get.to(() => const SupportScreen())),
            _buildMenuItem(context, Icons.settings_outlined, BaseLanguage.of(context).lblAppSettings, color: Colors.orange, onTap: () => Get.to(() => const SettingsScreen())),
            const SizedBox(height: 32),
            TextButton(
              onPressed: () {
                Get.dialog(
                  LogoutDialog(onLogout: () => controller.logout()),
                  barrierDismissible: true,
                );
              },
              child: Text(
                BaseLanguage.of(context).lblLogOut,
                style: const TextStyle(color: Colors.orange, fontWeight: FontWeight.bold, fontSize: 16),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              "Version 2.4.1 (Build 890)",
              style: TextStyle(color: Colors.grey[400], fontSize: 12),
            ),
            const SizedBox(height: 100), // Bottom padding for Nav Bar
          ],
        ),
      ),
    );
  }

  Widget _buildProfileHeader(BuildContext context, ProfileController controller) {
    return Column(
      children: [
        Stack(
          alignment: Alignment.bottomRight,
          children: [
            Container(
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: Colors.orange.withOpacity(0.2), width: 2),
              ),
              child: Obx(() => CustImageWidget(
                url: controller.profilePic.value,
                height: 100,
                width: 100,
                borderRadius: 50,
                fit: BoxFit.cover,
              )),
            ),
            Container(
              padding: const EdgeInsets.all(4),
              decoration: const BoxDecoration(
                color: Colors.orange,
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.check, color: Colors.white, size: 14),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Obx(() => Text(
          controller.userName.value,
          style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        )),
        const SizedBox(height: 4),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.stars, color: Colors.orange, size: 16),
            const SizedBox(width: 4),
            Obx(() => Text(
              controller.userType.value,
              style: const TextStyle(color: Colors.orange, fontWeight: FontWeight.bold, fontSize: 12, letterSpacing: 1),
            )),
          ],
        ),
      ],
    );
  }

  Widget _buildStats(BuildContext context, ProfileController controller) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0),
      child: Obx(
        () => Row(
          children: [
            Expanded(
              child: _buildStatCard(
                context,
                controller.points.value,
                BaseLanguage.of(context).lblPoints,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: _buildStatCard(
                context,
                controller.walletBalance,
                BaseLanguage.of(context).lblWallet,
                onTap: () => Get.to(() => const WalletScreen()),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatCard(BuildContext context, String value, String label, {VoidCallback? onTap}) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 20),
        decoration: BoxDecoration(
          color: const Color(0xFFFFF8F1),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          children: [
            Text(
              value,
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.orange),
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(fontSize: 10, color: Colors.grey[600], fontWeight: FontWeight.w500),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSection(BuildContext context, String title) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
      color: const Color(0xFFF9FAFB),
      child: Text(
        title,
        style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.black87),
      ),
    );
  }

  Widget _buildMenuItem(BuildContext context, IconData icon, String title, {String? subtitle, Color? color, required VoidCallback onTap}) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 4),
      leading: Icon(icon, color: color ?? Colors.grey[600], size: 24),
      title: Text(
        title,
        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500, color: Colors.black87),
      ),
      subtitle: subtitle != null
          ? Text(
              subtitle,
              style: const TextStyle(fontSize: 10, color: Colors.orange, fontWeight: FontWeight.bold),
            )
          : null,
      trailing: const Icon(Icons.chevron_right, color: Colors.grey, size: 20),
      onTap: onTap,
    );
  }
}
