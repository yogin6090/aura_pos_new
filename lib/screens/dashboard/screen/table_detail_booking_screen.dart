import 'package:aura_pos/screens/dashboard/controller/booking_controller.dart';
import 'package:aura_pos/screens/dashboard/controller/profile_controller.dart';
import 'package:aura_pos/screens/dashboard/model/restaurant_model.dart';
import 'package:aura_pos/utils/colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:flutter_svg/flutter_svg.dart';

class TableDetailBookingScreen extends StatelessWidget {
  final Restaurant restaurant;

  const TableDetailBookingScreen({super.key, required this.restaurant});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<BookingController>();
    final profileController = Get.put(ProfileController());

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: primaryColor, size: 20),
          onPressed: () => Get.back(),
        ),
        title: const Text(
          "Complete Booking",
          style: TextStyle(color: Color(0xFF1E293B), fontSize: 18, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildTableInfo(controller),
            Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildDateSection(controller),
                  const SizedBox(height: 32),
                  _buildTimeSection(controller),
                  const SizedBox(height: 32),
                  _buildAvailabilityStatus(controller),
                  const SizedBox(height: 32),
                  _buildDecorationSection(controller),
                  const SizedBox(height: 32),
                  _buildSpecialRequest(controller),
                  const SizedBox(height: 32),
                  Obx(() {
                    if (controller.selectedDecorations.isNotEmpty) {
                      return _buildPaymentSection(context, controller, profileController);
                    }
                    return const SizedBox.shrink();
                  }),
                  const SizedBox(height: 48),
                  _buildConfirmButton(controller),
                  const SizedBox(height: 40),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTableInfo(BookingController controller) {
    final table = controller.selectedTable.value;
    if (table == null) return const SizedBox.shrink();

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: primaryColor.withOpacity(0.05),
        border: Border(bottom: BorderSide(color: primaryColor.withOpacity(0.1))),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: const BoxDecoration(color: primaryColor, shape: BoxShape.circle),
            child: const Icon(Icons.restaurant_rounded, color: Colors.white, size: 32),
          ),
          const SizedBox(width: 20),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  table.name,
                  style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Color(0xFF1E293B)),
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Icon(Icons.person, size: 14, color: Colors.grey[600]),
                    const SizedBox(width: 4),
                    Text(
                      "${table.seats} Seats",
                      style: TextStyle(fontSize: 14, color: Colors.grey[600], fontWeight: FontWeight.w500),
                    ),
                    if (table.features != null && table.features!.isNotEmpty) ...[
                      const SizedBox(width: 12),
                      Icon(Icons.star_rounded, size: 14, color: Colors.grey[600]),
                      const SizedBox(width: 4),
                      Text(
                        table.features!.first,
                        style: TextStyle(fontSize: 14, color: Colors.grey[600], fontWeight: FontWeight.w500),
                      ),
                    ],
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDateSection(BookingController controller) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text("SELECT DATE", style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Color(0xFF1E293B))),
            Obx(() => Text(controller.formattedSelectedDate, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: primaryColor))),
          ],
        ),
        const SizedBox(height: 16),
        SizedBox(
          height: 90,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: controller.availableDates.length,
            itemBuilder: (context, index) {
              final date = controller.availableDates[index];
              return Obx(() {
                bool isSelected = DateFormat('yyyy-MM-dd').format(controller.selectedDate.value) == DateFormat('yyyy-MM-dd').format(date);
                return GestureDetector(
                  onTap: () => controller.updateDate(date),
                  child: Container(
                    width: 65,
                    margin: const EdgeInsets.only(right: 12),
                    decoration: BoxDecoration(
                      color: isSelected ? primaryColor : const Color(0xFFF8FAFC),
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: isSelected ? [BoxShadow(color: primaryColor.withOpacity(0.3), blurRadius: 10, offset: const Offset(0, 4))] : null,
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          DateFormat('EEE').format(date).toUpperCase(),
                          style: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                            color: isSelected ? Colors.white70 : Colors.grey[400],
                            letterSpacing: 0.5,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          DateFormat('d').format(date),
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: isSelected ? Colors.white : const Color(0xFF1E293B),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              });
            },
          ),
        ),
      ],
    );
  }

  Widget _buildTimeSection(BookingController controller) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text("SELECT TIME", style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Color(0xFF1E293B))),
        const SizedBox(height: 16),
        _timeGroup("AFTERNOON", controller.afternoonSlots, controller),
        const SizedBox(height: 20),
        _timeGroup("EVENING", controller.eveningSlots, controller),
      ],
    );
  }

  Widget _timeGroup(String title, List<String> slots, BookingController controller) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Colors.grey[400], letterSpacing: 1)),
        const SizedBox(height: 12),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: slots.map((slot) {
            return Obx(() {
              bool isSelected = controller.selectedTimeSlot.value == slot;
              return GestureDetector(
                onTap: () => controller.updateTimeSlot(slot),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                  decoration: BoxDecoration(
                    color: isSelected ? primaryColor : Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: isSelected ? primaryColor : const Color(0xFFE2E8F0)),
                  ),
                  child: Text(
                    slot,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: isSelected ? Colors.white : const Color(0xFF1E293B),
                    ),
                  ),
                ),
              );
            });
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildAvailabilityStatus(BookingController controller) {
    return Obx(() {
      // Mocking availability logic based on time slot
      bool isAvailable = !controller.selectedTimeSlot.value.contains("20:30"); 
      
      return Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isAvailable ? const Color(0xFFDCFCE7) : const Color(0xFFFEE2E2),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          children: [
            Icon(
              isAvailable ? Icons.check_circle_rounded : Icons.cancel_rounded,
              color: isAvailable ? const Color(0xFF15803D) : const Color(0xFFB91C1C),
              size: 20,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                isAvailable ? "Table is available for booking!" : "Sorry, this table is already booked for this slot.",
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                  color: isAvailable ? const Color(0xFF15803D) : const Color(0xFFB91C1C),
                ),
              ),
            ),
          ],
        ),
      );
    });
  }

  Widget _buildDecorationSection(BookingController controller) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text("ADD DECORATIONS & SERVICES", style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Color(0xFF1E293B))),
        const SizedBox(height: 16),
        ...controller.decorations.map((decoration) => Obx(() {
          bool isSelected = controller.selectedDecorations.contains(decoration);
          return GestureDetector(
            onTap: () => controller.toggleDecoration(decoration),
            child: Container(
              margin: const EdgeInsets.only(bottom: 12),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: isSelected ? primaryColor.withOpacity(0.05) : const Color(0xFFF8FAFC),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: isSelected ? primaryColor : Colors.transparent),
              ),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: isSelected ? primaryColor : Colors.white,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      isSelected ? Icons.check : Icons.add,
                      color: isSelected ? Colors.white : primaryColor,
                      size: 16,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Text(
                      decoration.name,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                        color: const Color(0xFF1E293B),
                      ),
                    ),
                  ),
                  Text(
                    "£${decoration.price.toStringAsFixed(2)}",
                    style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: primaryColor),
                  ),
                ],
              ),
            ),
          );
        })).toList(),
      ],
    );
  }

  Widget _buildSpecialRequest(BookingController controller) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text("SPECIAL REQUESTS", style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Color(0xFF1E293B))),
        const SizedBox(height: 16),
        TextField(
          onChanged: (val) => controller.specialRequestController.value = val,
          maxLines: 3,
          decoration: InputDecoration(
            hintText: "Add notes or special requests here...",
            hintStyle: TextStyle(color: Colors.grey[400], fontSize: 13),
            filled: true,
            fillColor: const Color(0xFFF8FAFC),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: BorderSide.none,
            ),
            contentPadding: const EdgeInsets.all(16),
          ),
        ),
      ],
    );
  }

  Widget _buildPaymentSection(BuildContext context, BookingController controller, ProfileController profileController) {
    final List<Map<String, dynamic>> methods = [
      {'id': 'WALLET', 'name': 'Aura Wallet', 'icon': Icons.account_balance_wallet, 'isSvg': false},
      {'id': 'RAZORPAY', 'name': 'Razorpay', 'image': 'assets/images/svg/razorpay.svg', 'isSvg': true},
      {'id': 'STRIPE', 'name': 'Stripe', 'image': 'assets/images/png/stripe.png', 'isSvg': false},
      {'id': 'PAYPAL', 'name': 'PayPal', 'image': 'assets/images/png/paypal.png', 'isSvg': false},
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Divider(height: 48),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text("PAYMENT METHOD", style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Color(0xFF1E293B))),
            Obx(() => Text(
              "Total: £${controller.decorationTotal.toStringAsFixed(2)}",
              style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: primaryColor),
            )),
          ],
        ),
        const SizedBox(height: 16),
        ...methods.map((method) => Obx(() {
          bool isSelected = controller.selectedPaymentMethod.value == method['id'];
          return GestureDetector(
            onTap: () => controller.selectedPaymentMethod.value = method['id'],
            child: Container(
              margin: const EdgeInsets.only(bottom: 8),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: isSelected ? primaryColor.withOpacity(0.05) : Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: isSelected ? primaryColor : const Color(0xFFF1F5F9),
                  width: isSelected ? 1.5 : 1,
                ),
              ),
              child: Row(
                children: [
                  Container(
                    width: 32,
                    height: 32,
                    padding: const EdgeInsets.all(6),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: const Color(0xFFF1F5F9)),
                    ),
                    child: method['id'] == 'WALLET'
                        ? Icon(method['icon'] as IconData, color: primaryColor, size: 16)
                        : (method['isSvg']
                            ? SvgPicture.asset(method['image'], fit: BoxFit.contain)
                            : Image.asset(method['image'], fit: BoxFit.contain)),
                  ),
                  const SizedBox(width: 12),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        method['name'],
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                          color: isSelected ? primaryColor : const Color(0xFF1E293B),
                        ),
                      ),
                      if (method['id'] == 'WALLET')
                        Text(
                          "Balance: ${profileController.walletBalance}",
                          style: TextStyle(fontSize: 10, color: Colors.grey[500], fontWeight: FontWeight.bold),
                        ),
                    ],
                  ),
                  const Spacer(),
                  if (isSelected)
                    const Icon(Icons.check_circle, color: primaryColor, size: 18)
                  else
                    Container(
                      width: 18,
                      height: 18,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(color: const Color(0xFFCBD5E1), width: 1.5),
                      ),
                    ),
                ],
              ),
            ),
          );
        })).toList(),
      ],
    );
  }

  Widget _buildConfirmButton(BookingController controller) {
    return Obx(() {
      bool isAvailable = !controller.selectedTimeSlot.value.contains("20:30"); 
      
      return ElevatedButton(
        onPressed: isAvailable ? () => controller.confirmBooking() : null,
        style: ElevatedButton.styleFrom(
          backgroundColor: primaryColor,
          foregroundColor: Colors.white,
          minimumSize: const Size(double.infinity, 64),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
          elevation: 8,
          shadowColor: primaryColor.withOpacity(0.4),
          disabledBackgroundColor: Colors.grey[300],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              controller.selectedDecorations.isNotEmpty ? "Pay & Book Now" : "Confirm Booking",
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(width: 12),
            const Icon(Icons.arrow_forward, size: 20),
          ],
        ),
      );
    });
  }
}
