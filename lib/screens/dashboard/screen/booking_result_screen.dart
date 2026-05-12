import 'package:aura_pos/screens/dashboard/controller/booking_controller.dart';
import 'package:aura_pos/utils/colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class BookingResultScreen extends StatelessWidget {
  const BookingResultScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<BookingController>();
    final restaurant = controller.selectedRestaurant.value;

    return Scaffold(
      backgroundColor: scaffoldColorLight,
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 40.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _buildSuccessIcon(),
                const SizedBox(height: 32),
                const Text(
                  "Reservation Confirmed!",
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: textPrimaryLightColor),
                ),
                const SizedBox(height: 12),
                Text(
                  "Your table at ${restaurant?.name ?? 'the restaurant'} has been successfully booked.",
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 16, color: textSecondaryLightColor),
                ),
                const SizedBox(height: 48),
                _buildReservationCard(controller),
                const SizedBox(height: 64),
                _buildDoneButton(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSuccessIcon() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.green.withOpacity(0.1),
        shape: BoxShape.circle,
      ),
      child: const Icon(
        Icons.check_circle_outline,
        color: Colors.green,
        size: 80,
      ),
    );
  }

  Widget _buildReservationCard(BookingController controller) {
    final dateStr = DateFormat('EEEE, d MMMM yyyy').format(controller.selectedDate.value);
    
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
          _buildRow("Restaurant", controller.selectedRestaurant.value?.name ?? "N/A"),
          const Divider(height: 32),
          _buildRow("Date", dateStr, isBold: true),
          const Divider(height: 32),
          _buildRow("Time", controller.selectedTimeSlot.value, isBold: true),
          const Divider(height: 32),
          _buildRow("Guests", "${controller.guestCount.value} People"),
          const Divider(height: 32),
          _buildRow("Booking ID", "#AURA-RES-${DateTime.now().millisecond}Z"),
        ],
      ),
    );
  }

  Widget _buildRow(String label, String value, {bool isBold = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: const TextStyle(color: textSecondaryLightColor, fontSize: 13)),
        Text(
          value,
          style: TextStyle(
            fontWeight: isBold ? FontWeight.bold : FontWeight.w500,
            fontSize: isBold ? 16 : 14,
            color: isBold ? primaryColor : textPrimaryLightColor,
          ),
        ),
      ],
    );
  }

  Widget _buildDoneButton() {
    return ElevatedButton(
      onPressed: () => Get.back(closeOverlays: true),
      style: ElevatedButton.styleFrom(
        backgroundColor: primaryColor,
        foregroundColor: Colors.white,
        minimumSize: const Size(double.infinity, 60),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
      child: const Text("Done", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
    );
  }
}
