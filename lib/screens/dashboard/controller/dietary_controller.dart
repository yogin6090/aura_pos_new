import 'package:flutter/material.dart';
import 'package:get/get.dart';

class DietaryController extends GetxController {
  // Core Dietary Labels (Single Selection)
  var selectedCoreLabel = "Vegetarian".obs;

  final List<Map<String, String>> coreLabels = [
    {
      "title": "Vegetarian",
      "image": "https://images.unsplash.com/photo-1512621776951-a57141f2eefd?q=80&w=1000&auto=format&fit=crop",
    },
    {
      "title": "Vegan",
      "image": "https://images.unsplash.com/photo-1511690656952-34342bb7c2f2?q=80&w=1000&auto=format&fit=crop",
    },
    {
      "title": "Jain",
      "image": "https://images.unsplash.com/photo-1546069901-ba9599a7e63c?q=80&w=1000&auto=format&fit=crop",
    },
    {
      "title": "Gluten-Free",
      "image": "https://images.unsplash.com/photo-1509440159596-0249088772ff?q=80&w=1000&auto=format&fit=crop",
    },
  ];

  // Common Allergies (Multiple Selection)
  var selectedAllergies = <String>["Peanut", "Soy"].obs;
  final List<String> commonAllergies = [
    "Peanut", "Dairy", "Shellfish", "Soy", "Egg", "Tree Nuts", "Fish"
  ];

  // Other Allergies
  final otherAllergiesController = TextEditingController();

  // Preferences
  var noOnionGarlic = false.obs;

  void selectCoreLabel(String label) {
    selectedCoreLabel.value = label;
  }

  void toggleAllergy(String allergy) {
    if (selectedAllergies.contains(allergy)) {
      selectedAllergies.remove(allergy);
    } else {
      selectedAllergies.add(allergy);
    }
  }

  void savePreferences() {
    // Mock save logic
    Get.snackbar(
      "Success",
      "Your dietary preferences have been saved.",
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.green,
      colorText: Colors.white,
      margin: const EdgeInsets.all(16),
    );
  }

  @override
  void onClose() {
    otherAllergiesController.dispose();
    super.onClose();
  }
}
