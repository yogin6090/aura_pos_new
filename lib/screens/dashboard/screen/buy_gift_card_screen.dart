import 'package:aura_pos/components/aura_app_bar.dart';
import 'package:aura_pos/components/cached_image_widget.dart';
import 'package:aura_pos/screens/dashboard/controller/gift_card_controller.dart';
import 'package:aura_pos/screens/dashboard/screen/gift_card_details_screen.dart';
import 'package:aura_pos/utils/colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BuyGiftCardScreen extends StatelessWidget {
  const BuyGiftCardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(GiftCardController());

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: const AuraAppBar(title: "Buy a Gift Card"),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 24),
            _buildSectionHeader("Select a Design"),
            const SizedBox(height: 16),
            _buildDesignSelector(controller),
            const SizedBox(height: 32),
            _buildSectionHeader("Select Amount"),
            const SizedBox(height: 16),
            _buildAmountSelector(controller),
            const SizedBox(height: 32),
            _buildSectionHeader("Recipient Details"),
            const SizedBox(height: 16),
            _buildRecipientForm(controller),
            const SizedBox(height: 48),
            _buildNextButton(controller),
            const SizedBox(height: 48),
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
        style: const TextStyle(
          fontSize: 18,
          fontFamily: 'serif',
          fontWeight: FontWeight.bold,
          color: Color(0xFF1E293B),
        ),
      ),
    );
  }

  Widget _buildDesignSelector(GiftCardController controller) {
    return SizedBox(
      height: 220,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: controller.designs.length,
        itemBuilder: (context, index) {
          final design = controller.designs[index];
          return Obx(() {
            bool isSelected = controller.selectedDesignIndex.value == index;
            return GestureDetector(
              onTap: () => controller.selectDesign(index),
              child: Container(
                width: 280,
                margin: const EdgeInsets.symmetric(horizontal: 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: isSelected ? primaryColor : Colors.transparent,
                          width: 2,
                        ),
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(18),
                        child: Stack(
                          children: [
                            CustImageWidget(
                              url: design.image,
                              height: 160,
                              width: 280,
                              fit: BoxFit.cover,
                            ),
                            Container(
                              height: 160,
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  begin: Alignment.topCenter,
                                  end: Alignment.bottomCenter,
                                  colors: [
                                    Colors.transparent,
                                    Colors.black.withOpacity(0.7),
                                  ],
                                ),
                              ),
                            ),
                            Positioned(
                              left: 16,
                              bottom: 16,
                              child: Text(
                                design.title,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 18,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      design.title,
                      style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Color(0xFF1E293B)),
                    ),
                    Text(
                      design.description,
                      style: TextStyle(fontSize: 12, color: Colors.grey[500]),
                    ),
                  ],
                ),
              ),
            );
          });
        },
      ),
    );
  }

  Widget _buildAmountSelector(GiftCardController controller) {
    final List<double> amounts = [500, 1000, 2000];
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: amounts.map((amount) {
              return Obx(() {
                bool isSelected = !controller.isCustomAmount.value && controller.selectedAmount.value == amount;
                return GestureDetector(
                  onTap: () => controller.selectAmount(amount),
                  child: Container(
                    width: (Get.width - 48 - 32) / 3,
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    decoration: BoxDecoration(
                      color: isSelected ? primaryColor : const Color(0xFFFFF8F1),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Center(
                      child: Text(
                        "₹${amount.toInt()}",
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: isSelected ? Colors.white : primaryColor,
                        ),
                      ),
                    ),
                  ),
                );
              });
            }).toList(),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: controller.customAmountController,
            keyboardType: TextInputType.number,
            onChanged: (v) => controller.setCustomAmount(v),
            decoration: InputDecoration(
              prefixText: "₹ ",
              hintText: "Enter custom amount",
              contentPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(20),
                borderSide: const BorderSide(color: Color(0xFFF1F5F9)),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(20),
                borderSide: const BorderSide(color: Color(0xFFF1F5F9)),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(20),
                borderSide: const BorderSide(color: primaryColor),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRecipientForm(GiftCardController controller) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildFormField("Recipient Name", "Who is this for?", controller.recipientNameController),
          const SizedBox(height: 20),
          _buildFormField("Email or Mobile", "Where should we send it?", controller.recipientContactController),
          const SizedBox(height: 20),
          _buildFormField("Personal Message", "Add a sweet note...", controller.personalMessageController, maxLines: 3),
        ],
      ),
    );
  }

  Widget _buildFormField(String label, String hint, TextEditingController fieldController, {int maxLines = 1}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Color(0xFF64748B)),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: fieldController,
          maxLines: maxLines,
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: TextStyle(color: Colors.grey[400], fontSize: 14),
            contentPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(20),
              borderSide: const BorderSide(color: Color(0xFFF1F5F9)),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(20),
              borderSide: const BorderSide(color: Color(0xFFF1F5F9)),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(20),
              borderSide: const BorderSide(color: primaryColor),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildNextButton(GiftCardController controller) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0),
      child: ElevatedButton(
        onPressed: () {
          Get.to(() => GiftCardDetailsScreen(giftCard: controller.generateGiftCard()));
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: primaryColor,
          foregroundColor: Colors.white,
          minimumSize: const Size(double.infinity, 64),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          elevation: 4,
          shadowColor: primaryColor.withOpacity(0.4),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: const [
            Text("Next to Payment", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            SizedBox(width: 8),
            Icon(Icons.arrow_forward, size: 20),
          ],
        ),
      ),
    );
  }
}
