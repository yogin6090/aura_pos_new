import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SupportController extends GetxController {
  final searchController = TextEditingController();

  final List<Map<String, dynamic>> helpCategories = [
    {
      "title": "Reservations",
      "icon": Icons.calendar_today_outlined,
    },
    {
      "title": "Payments",
      "icon": Icons.payments_outlined,
    },
    {
      "title": "Loyalty Program",
      "icon": Icons.stars_outlined,
    },
    {
      "title": "Technical Support",
      "icon": Icons.build_outlined,
    },
  ];

  final List<String> faqs = [
    "How do I change my booking time?",
    "Can I split the bill via the app?",
    "Where can I see my Aura Points?",
    "How do I cancel a reservation?",
  ];

  void openChat() {
    Get.snackbar(
      "Aura Concierge",
      "Connecting you to an agent...",
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.orange,
      colorText: Colors.white,
      margin: const EdgeInsets.all(16),
    );
  }

  @override
  void onClose() {
    searchController.dispose();
    super.onClose();
  }
}
