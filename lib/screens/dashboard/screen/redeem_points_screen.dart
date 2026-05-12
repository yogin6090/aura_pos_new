import 'package:aura_pos/components/aura_app_bar.dart';
import 'package:aura_pos/components/cached_image_widget.dart';
import 'package:aura_pos/screens/dashboard/controller/loyalty_controller.dart';
import 'package:aura_pos/screens/dashboard/model/loyalty_model.dart';
import 'package:aura_pos/utils/colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class RedeemPointsScreen extends StatelessWidget {
  const RedeemPointsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(LoyaltyController());

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: const AuraAppBar(title: "Redeem Aura Points"),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 24),
            _buildPointsBalanceCard(controller),
            const SizedBox(height: 32),
            _buildSectionHeader("Select Method"),
            const SizedBox(height: 16),
            _buildRedemptionMethods(controller),
            const SizedBox(height: 32),
            _buildSectionHeader("Amount to Redeem"),
            const SizedBox(height: 16),
            _buildRedemptionSlider(controller),
            const SizedBox(height: 32),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    "Exclusive Vouchers",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF1E293B)),
                  ),
                  TextButton(
                    onPressed: () {},
                    child: const Text(
                      "SEE ALL",
                      style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: primaryColor),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            _buildVouchersList(controller),
            const SizedBox(height: 32),
            _buildConfirmButton(controller),
            const SizedBox(height: 48),
          ],
        ),
      ),
    );
  }

  Widget _buildPointsBalanceCard(LoyaltyController controller) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0),
      child: Container(
        padding: const EdgeInsets.all(24),
        width: double.infinity,
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFFE68A44), Color(0xFFD97706)],
          ),
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(
              color: primaryColor.withOpacity(0.3),
              blurRadius: 15,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  "AVAILABLE POINTS",
                  style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Colors.white70, letterSpacing: 1),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Obx(() => Text(
                    controller.membershipType.value,
                    style: const TextStyle(fontSize: 9, fontWeight: FontWeight.bold, color: Colors.white),
                  )),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              crossAxisAlignment: CrossAxisAlignment.baseline,
              textBaseline: TextBaseline.alphabetic,
              children: [
                Obx(() => Text(
                  controller.availablePoints.value.toString().replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (Match m) => '${m[1]},'),
                  style: const TextStyle(fontSize: 36, fontWeight: FontWeight.bold, color: Colors.white),
                )),
                const SizedBox(width: 8),
                const Text(
                  "Pts",
                  style: TextStyle(fontSize: 18, color: Colors.white70),
                ),
              ],
            ),
            const SizedBox(height: 24),
            Container(
              height: 1,
              width: double.infinity,
              color: Colors.white.withOpacity(0.2),
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Obx(() => Text(
                  "Value: ₹${(controller.availablePoints.value * controller.conversionRate).toStringAsFixed(2)}",
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500, color: Colors.white),
                )),
                const Icon(Icons.info_outline, color: Colors.white70, size: 20),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0),
      child: Text(
        title,
        style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF1E293B)),
      ),
    );
  }

  Widget _buildRedemptionMethods(LoyaltyController controller) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0),
      child: Column(
        children: [
          _buildMethodTile(
            controller,
            RedemptionMethod.bill,
            "Redeem Against Bill",
            "Full redemption only applied to checkout",
          ),
          const SizedBox(height: 12),
          _buildMethodTile(
            controller,
            RedemptionMethod.vouchers,
            "Purchase Vouchers",
            "Convert points to exclusive partner offers",
          ),
          const SizedBox(height: 12),
          _buildMethodTile(
            controller,
            RedemptionMethod.gift,
            "Gift Points",
            "Transfer points to friends and family",
          ),
        ],
      ),
    );
  }

  Widget _buildMethodTile(LoyaltyController controller, RedemptionMethod method, String title, String subtitle) {
    return Obx(() {
      bool isSelected = controller.selectedMethod.value == method;
      return GestureDetector(
        onTap: () => controller.selectMethod(method),
        child: Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: isSelected ? primaryColor : const Color(0xFFF1F5F9), width: isSelected ? 2 : 1),
            boxShadow: isSelected
                ? [BoxShadow(color: primaryColor.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, 4))]
                : null,
          ),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Color(0xFF1E293B)),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      subtitle,
                      style: TextStyle(fontSize: 12, color: Colors.grey[500]),
                    ),
                  ],
                ),
              ),
              Container(
                height: 24,
                width: 24,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: isSelected ? primaryColor : Colors.grey[300]!, width: 2),
                ),
                child: isSelected
                    ? Center(child: Container(height: 12, width: 12, decoration: const BoxDecoration(color: primaryColor, shape: BoxShape.circle)))
                    : null,
              ),
            ],
          ),
        ),
      );
    });
  }

  Widget _buildRedemptionSlider(LoyaltyController controller) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0),
      child: Container(
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: const Color(0xFFF8FAFC),
          borderRadius: BorderRadius.circular(24),
        ),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  "Amount to Redeem",
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: Color(0xFF475569)),
                ),
                Row(
                  children: [
                    const Text(
                      "Auto-apply Max",
                      style: TextStyle(fontSize: 12, color: Color(0xFF64748B)),
                    ),
                    Obx(() => Switch(
                      value: controller.autoApplyMax.value,
                      onChanged: (v) => controller.toggleAutoApply(v),
                      activeColor: primaryColor,
                    )),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 8),
            Obx(() => SliderTheme(
              data: SliderTheme.of(Get.context!).copyWith(
                activeTrackColor: primaryColor,
                inactiveTrackColor: const Color(0xFFE2E8F0),
                thumbColor: primaryColor,
                overlayColor: primaryColor.withOpacity(0.12),
                thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 10),
                trackHeight: 4,
              ),
              child: Slider(
                value: controller.pointsToRedeem.value,
                min: 0,
                max: controller.availablePoints.value.toDouble(),
                onChanged: (v) => controller.updateRedemptionPoints(v),
              ),
            )),
            const SizedBox(height: 16),
            Container(height: 1, color: const Color(0xFFE2E8F0)),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text("POINTS SELECTED", style: TextStyle(fontSize: 9, fontWeight: FontWeight.bold, color: Color(0xFF94A3B8), letterSpacing: 1)),
                      const SizedBox(height: 4),
                      Obx(() => Text(
                        controller.pointsToRedeem.value.toInt().toString(),
                        style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Color(0xFF1E293B)),
                      )),
                    ],
                  ),
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      const Text("NET DISCOUNT", style: TextStyle(fontSize: 9, fontWeight: FontWeight.bold, color: Color(0xFF94A3B8), letterSpacing: 1)),
                      const SizedBox(height: 4),
                      Obx(() => Text(
                        "₹${controller.currentNetDiscount.toStringAsFixed(2)}",
                        style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Color(0xFFC2410C)),
                      )),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildVouchersList(LoyaltyController controller) {
    return SizedBox(
      height: 280,
      child: Obx(() => ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: controller.exclusiveVouchers.length,
        itemBuilder: (context, index) {
          final voucher = controller.exclusiveVouchers[index];
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: Container(
              width: 260,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: const Color(0xFFF1F5F9)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ClipRRect(
                    borderRadius: const BorderRadius.only(topLeft: Radius.circular(20), topRight: Radius.circular(20)),
                    child: CustImageWidget(
                      url: voucher.imageUrl,
                      height: 140,
                      width: 260,
                      fit: BoxFit.cover,
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          voucher.condition,
                          style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Color(0xFFC2410C), letterSpacing: 1),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          voucher.title,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Color(0xFF1E293B)),
                        ),
                        const SizedBox(height: 12),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              "${voucher.pointsCost} Pts",
                              style: const TextStyle(fontSize: 13, color: Color(0xFF64748B)),
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                              decoration: BoxDecoration(
                                color: const Color(0xFFFFF7ED),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: const Text("Redeem", style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: primaryColor)),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      )),
    );
  }

  Widget _buildConfirmButton(LoyaltyController controller) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0),
      child: ElevatedButton(
        onPressed: () => controller.confirmRedemption(),
        style: ElevatedButton.styleFrom(
          backgroundColor: primaryColor,
          foregroundColor: Colors.white,
          minimumSize: const Size(double.infinity, 64),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          elevation: 6,
          shadowColor: primaryColor.withOpacity(0.4),
        ),
        child: const Text("Confirm Redemption", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
      ),
    );
  }
}
