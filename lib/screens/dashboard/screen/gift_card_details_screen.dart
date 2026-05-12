import 'package:aura_pos/components/aura_app_bar.dart';
import 'package:aura_pos/components/cached_image_widget.dart';
import 'package:aura_pos/screens/dashboard/model/gift_card_model.dart';
import 'package:aura_pos/utils/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

class GiftCardDetailsScreen extends StatelessWidget {
  final GiftCardModel giftCard;

  const GiftCardDetailsScreen({super.key, required this.giftCard});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AuraAppBar(title: "${giftCard.design.title} Gift Card"),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
        child: Column(
          children: [
            _buildGiftCardVisualization(),
            const SizedBox(height: 32),
            _buildBalanceDisplay(),
            const SizedBox(height: 32),
            _buildMessageBlock(),
            const SizedBox(height: 32),
            _buildCodeAndQrSection(),
            const SizedBox(height: 48),
            _buildRedeemButton(),
            const SizedBox(height: 16),
            const Text(
              "Terms and conditions apply. Applicable at all Aura Dine locations.",
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 10, color: Color(0xFF94A3B8)),
            ),
            const SizedBox(height: 48),
          ],
        ),
      ),
    );
  }

  Widget _buildGiftCardVisualization() {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24),
        child: Stack(
          children: [
            CustImageWidget(
              url: giftCard.design.image,
              height: 200,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
            Container(
              height: 200,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.black.withOpacity(0.2),
                    Colors.black.withOpacity(0.8),
                  ],
                ),
              ),
            ),
            Positioned(
              left: 24,
              bottom: 24,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "GIFT CARD.",
                    style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Colors.white70, letterSpacing: 1),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    giftCard.design.title.toUpperCase(),
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      fontFamily: 'serif',
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBalanceDisplay() {
    return Column(
      children: [
        Text(
          "₹${giftCard.amount.toInt().toString().replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (Match m) => '${m[1]},')}",
          style: const TextStyle(fontSize: 48, fontWeight: FontWeight.bold, color: Color(0xFF1E293B), fontFamily: 'serif'),
        ),
        const Text(
          "AVAILABLE BALANCE",
          style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: primaryColor, letterSpacing: 1.5),
        ),
      ],
    );
  }

  Widget _buildMessageBlock() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: const Color(0xFFFFF8F1),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.format_quote, color: primaryColor, size: 24),
          const SizedBox(height: 8),
          Text(
            giftCard.personalMessage,
            style: const TextStyle(
              fontSize: 15,
              fontStyle: FontStyle.italic,
              color: Color(0xFF475569),
              height: 1.5,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            "– From ${giftCard.recipientName}",
            style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Color(0xFF1E293B)),
          ),
        ],
      ),
    );
  }

  Widget _buildCodeAndQrSection() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: const Color(0xFFF1F5F9)),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "GIFT CARD CODE",
                  style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: primaryColor, letterSpacing: 1),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Text(
                      giftCard.code,
                      style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF1E293B)),
                    ),
                    const SizedBox(width: 12),
                    GestureDetector(
                      onTap: () {
                        Clipboard.setData(ClipboardData(text: giftCard.code));
                        Get.snackbar("Copied", "Gift card code copied to clipboard", 
                          snackPosition: SnackPosition.BOTTOM, margin: const EdgeInsets.all(16));
                      },
                      child: Container(
                        padding: const EdgeInsets.all(6),
                        decoration: BoxDecoration(
                          color: const Color(0xFFFFF7ED),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Icon(Icons.copy, size: 14, color: primaryColor),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                _buildInfoRow("VALID TILL", giftCard.expiryDate),
                const SizedBox(height: 12),
                _buildInfoRow("TYPE", giftCard.type),
              ],
            ),
          ),
          Column(
            children: const [
              CustImageWidget(
                url: "https://api.qrserver.com/v1/create-qr-code/?size=150x150&data=AURA-8X2K-91LP",
                height: 80,
                width: 80,
              ),
              SizedBox(height: 8),
              Text(
                "SCAN TO REDEEM",
                style: TextStyle(fontSize: 8, fontWeight: FontWeight.bold, color: Color(0xFF94A3B8)),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(fontSize: 9, fontWeight: FontWeight.bold, color: Color(0xFF94A3B8), letterSpacing: 0.5),
        ),
        Text(
          value,
          style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: Color(0xFF1E293B)),
        ),
      ],
    );
  }

  Widget _buildRedeemButton() {
    return ElevatedButton(
      onPressed: () {
        Get.snackbar("Success", "Gift card successfully applied to your balance!", 
          snackPosition: SnackPosition.BOTTOM, backgroundColor: Colors.green, colorText: Colors.white, margin: const EdgeInsets.all(16));
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: primaryColor,
        foregroundColor: Colors.white,
        minimumSize: const Size(double.infinity, 64),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        elevation: 6,
        shadowColor: primaryColor.withOpacity(0.4),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: const [
          Text("Redeem Now", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
          SizedBox(width: 8),
          Icon(Icons.restaurant, size: 20),
        ],
      ),
    );
  }
}
