import 'package:aura_pos/screens/dashboard/controller/booking_controller.dart';
import 'package:aura_pos/screens/dashboard/model/restaurant_model.dart';
import 'package:aura_pos/screens/booking/model/booking_models.dart';
import 'package:aura_pos/screens/dashboard/screen/table_detail_booking_screen.dart';
import 'package:aura_pos/utils/colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class TableBookingScreen extends StatelessWidget {
  final Restaurant restaurant;

  const TableBookingScreen({super.key, required this.restaurant});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(BookingController());
    controller.initBooking(restaurant);

    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: primaryColor, size: 20),
          onPressed: () => Get.back(),
        ),
        title: Column(
          children: [
            const Text(
              "Select a Table",
              style: TextStyle(color: Color(0xFF1E293B), fontSize: 18, fontWeight: FontWeight.bold),
            ),
            Text(
              restaurant.name.toUpperCase(),
              style: const TextStyle(color: primaryColor, fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 1),
            ),
          ],
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          _buildSummaryHeader(controller),
          _buildFloorSelector(controller),
          Expanded(child: _buildTableList(controller)),
        ],
      ),
    );
  }

  Widget _buildSummaryHeader(BookingController controller) {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.all(20),
      child: Row(
        children: [
          Expanded(
            child: _summaryItem(
              "Total Tables",
              controller.totalTablesCount.toString(),
              Icons.grid_view_rounded,
              const Color(0xFF6366F1),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: _summaryItem(
              "Available Now",
              controller.availableTablesCount.toString(),
              Icons.event_available_rounded,
              const Color(0xFF10B981),
            ),
          ),
        ],
      ),
    );
  }

  Widget _summaryItem(String label, String value, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color.withOpacity(0.05),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withOpacity(0.1)),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(color: color.withOpacity(0.1), shape: BoxShape.circle),
            child: Icon(icon, color: color, size: 20),
          ),
          const SizedBox(width: 8),
          Flexible(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  label,
                  style: TextStyle(fontSize: 9, color: Colors.grey[600], fontWeight: FontWeight.bold),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                Text(
                  value,
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: color),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFloorSelector(BookingController controller) {
    return Container(
      height: 70,
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        itemCount: controller.floors.length,
        itemBuilder: (context, index) {
          final floor = controller.floors[index];
          return Obx(() {
            bool isSelected = controller.selectedFloor.value == floor;
            return GestureDetector(
              onTap: () => controller.selectedFloor.value = floor,
              child: Container(
                margin: const EdgeInsets.only(right: 12),
                padding: const EdgeInsets.symmetric(horizontal: 24),
                decoration: BoxDecoration(
                  color: isSelected ? primaryColor : Colors.white,
                  borderRadius: BorderRadius.circular(30),
                  boxShadow: isSelected ? [BoxShadow(color: primaryColor.withOpacity(0.3), blurRadius: 10, offset: const Offset(0, 4))] : null,
                  border: Border.all(color: isSelected ? Colors.transparent : const Color(0xFFF1F5F9)),
                ),
                child: Center(
                  child: Text(
                    floor.name,
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                      color: isSelected ? Colors.white : const Color(0xFF64748B),
                    ),
                  ),
                ),
              ),
            );
          });
        },
      ),
    );
  }

  Widget _buildTableList(BookingController controller) {
    return Obx(() {
      final floor = controller.selectedFloor.value;
      if (floor == null) return const SizedBox.shrink();

      return GridView.builder(
        padding: const EdgeInsets.all(20),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 0.9,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
        ),
        itemCount: floor.tables.length,
        itemBuilder: (context, index) {
          final table = floor.tables[index];
          return _buildTableCard(table, controller);
        },
      );
    });
  }

  Widget _buildTableCard(RestaurantTable table, BookingController controller) {
    return GestureDetector(
      onTap: () {
        controller.selectedTable.value = table;
        Get.to(() => TableDetailBookingScreen(restaurant: controller.selectedRestaurant.value!));
      },
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: const Color(0xFFF1F5F9)),
          boxShadow: [
            BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 10, offset: const Offset(0, 4)),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Stack(
              alignment: Alignment.center,
              children: [
                Container(
                  width: 60,
                  height: 60,
                  decoration: BoxDecoration(
                    color: primaryColor.withOpacity(0.1),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.restaurant_rounded, color: primaryColor, size: 28),
                ),
                Positioned(
                  bottom: 0,
                  right: 0,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: const Color(0xFFF1F5F9)),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.person, size: 10, color: Color(0xFF64748B)),
                        const SizedBox(width: 2),
                        Text(
                          table.seats.toString(),
                          style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Color(0xFF1E293B)),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              table.name,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15, color: Color(0xFF1E293B)),
            ),
            if (table.features != null && table.features!.isNotEmpty) ...[
              const SizedBox(height: 4),
              Text(
                table.features!.first,
                style: TextStyle(fontSize: 10, color: Colors.grey[500], fontWeight: FontWeight.w500),
              ),
            ],
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: table.isAvailable ? const Color(0xFFDCFCE7) : const Color(0xFFFEE2E2),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                table.isAvailable ? "AVAILABLE" : "OCCUPIED",
                style: TextStyle(
                  fontSize: 8,
                  fontWeight: FontWeight.bold,
                  color: table.isAvailable ? const Color(0xFF15803D) : const Color(0xFFB91C1C),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
