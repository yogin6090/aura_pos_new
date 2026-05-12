import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../model/gift_card_model.dart';

class GiftCardController extends GetxController {
  // Available Designs
  final List<GiftCardDesign> designs = [
    GiftCardDesign(
      title: "Aura Dine",
      image: "https://images.unsplash.com/photo-1514362545857-3bc16c4c7d1b?q=80&w=1000&auto=format&fit=crop",
      description: "Classic Aura style",
    ),
    GiftCardDesign(
      title: "Celebration",
      image: "https://images.unsplash.com/photo-1530103043960-ef38714abb15?q=80&w=1000&auto=format&fit=crop",
      description: "Make it special",
    ),
    GiftCardDesign(
      title: "Elegant Night",
      image: "https://images.unsplash.com/photo-1544145945-f904253db0ad?q=80&w=1000&auto=format&fit=crop",
      description: "A touch of luxury",
    ),
  ];

  // Form State
  var selectedDesignIndex = 0.obs;
  var selectedAmount = 1000.0.obs;
  var isCustomAmount = false.obs;

  final customAmountController = TextEditingController();
  final recipientNameController = TextEditingController();
  final recipientContactController = TextEditingController();
  final personalMessageController = TextEditingController();

  void selectDesign(int index) {
    selectedDesignIndex.value = index;
  }

  void selectAmount(double amount) {
    selectedAmount.value = amount;
    isCustomAmount.value = false;
    customAmountController.clear();
  }

  void setCustomAmount(String value) {
    if (value.isNotEmpty) {
      selectedAmount.value = double.tryParse(value) ?? 0.0;
      isCustomAmount.value = true;
    }
  }

  GiftCardModel generateGiftCard() {
    return GiftCardModel(
      design: designs[selectedDesignIndex.value],
      amount: selectedAmount.value,
      recipientName: recipientNameController.text.isEmpty ? "Sarah" : recipientNameController.text,
      recipientContact: recipientContactController.text,
      personalMessage: personalMessageController.text.isEmpty 
          ? "Happy Birthday! Enjoy a wonderful evening of fine dining at Aura. Hope you have a fantastic year ahead!" 
          : personalMessageController.text,
      code: "AURA-8X2K-91LP",
      expiryDate: "Dec 31, 2024",
    );
  }

  @override
  void onClose() {
    customAmountController.dispose();
    recipientNameController.dispose();
    recipientContactController.dispose();
    personalMessageController.dispose();
    super.onClose();
  }
}
