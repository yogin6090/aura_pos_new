import 'dart:math';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../model/loyalty_model.dart';
import '../screen/redemption_success_dialog.dart';
import '../screen/redemption_fail_dialog.dart';

class LoyaltyController extends GetxController {
  // Mock User Data
  var availablePoints = 2500.obs;
  var conversionRate = 0.1; // 1 point = ₹0.1
  var membershipType = "AURA GOLD MEMBER".obs;

  // Selected Redemption Data
  var selectedMethod = RedemptionMethod.bill.obs;
  var pointsToRedeem = 0.0.obs;
  var autoApplyMax = false.obs;

  // Exclusive Vouchers
  var exclusiveVouchers = <VoucherModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    _loadMockVouchers();
    pointsToRedeem.value = 1250.0; // Initial mock value from design
  }

  void _loadMockVouchers() {
    exclusiveVouchers.addAll([
      VoucherModel(
        id: 1,
        title: "Complimentary Artisanal Dessert",
        imageUrl: "https://images.unsplash.com/photo-1551024601-bec78aea704b?q=80&w=1000&auto=format&fit=crop",
        pointsCost: 500,
        condition: "DINE-IN ONLY",
      ),
      VoucherModel(
        id: 2,
        title: "Buy 1 Get 1 House Pour",
        imageUrl: "https://images.unsplash.com/photo-1514362545857-3bc16c4c7d1b?q=80&w=1000&auto=format&fit=crop",
        pointsCost: 800,
        condition: "HAPPY HOURS",
      ),
      VoucherModel(
        id: 3,
        title: "Signature Cocktail Experience",
        imageUrl: "https://images.unsplash.com/photo-1536935338788-846bb9981813?q=80&w=1000&auto=format&fit=crop",
        pointsCost: 1200,
        condition: "WEEKENDS ONLY",
      ),
    ]);
  }

  // Calculated Values
  double get currentNetDiscount => pointsToRedeem.value * conversionRate;
  double get availableValue => availablePoints.value * conversionRate;

  void updateRedemptionPoints(double value) {
    pointsToRedeem.value = value;
  }

  void toggleAutoApply(bool value) {
    autoApplyMax.value = value;
    if (value) {
      pointsToRedeem.value = availablePoints.value.toDouble();
    }
  }

  void selectMethod(RedemptionMethod method) {
    selectedMethod.value = method;
  }

  void confirmRedemption() {
    final random = Random();
    final isSuccess = random.nextBool(); // 50% chance of success

    if (isSuccess) {
      Get.bottomSheet(
        RedemptionSuccessDialog(
          pointsDeducted: pointsToRedeem.value.toInt(),
          valueApplied: "₹${currentNetDiscount.toStringAsFixed(2)} Credits",
          remainingBalance: availablePoints.value - pointsToRedeem.value.toInt(),
        ),
        isScrollControlled: true,
        backgroundColor: Colors.transparent,
      );
    } else {
      Get.bottomSheet(
        const RedemptionFailDialog(),
        isScrollControlled: true,
        backgroundColor: Colors.transparent,
      );
    }
  }
}
