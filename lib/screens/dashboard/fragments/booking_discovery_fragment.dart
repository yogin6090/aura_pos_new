import 'package:intl/intl.dart';
import 'package:aura_pos/screens/dashboard/controller/booking_controller.dart';
import 'package:aura_pos/components/cached_image_widget.dart';
import 'package:aura_pos/screens/dashboard/controller/dashboard_controller.dart';
import 'package:aura_pos/screens/dashboard/model/restaurant_model.dart';
import 'package:aura_pos/screens/dashboard/screen/restaurant_menu_screen.dart';
import 'package:aura_pos/screens/dashboard/screen/table_booking_screen.dart';
import 'package:aura_pos/utils/colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:aura_pos/screens/dashboard/screen/booking_details_screen.dart';

class BookingDiscoveryFragment extends StatelessWidget {
  const BookingDiscoveryFragment({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<DashboardController>();
    final bookingController = Get.put(BookingController());
    
    // Mock restaurant data
    final List<Restaurant> nearestRestaurants = [
      Restaurant(
        id: "1",
        name: "The Terracotta Lounge",
        image: "https://images.unsplash.com/photo-1517248135467-4c7edcad34c4?q=80&w=2070&auto=format&fit=crop",
        cuisine: "Lounge & Bar",
        location: "Mayfair, London",
        rating: 4.9,
        distance: 0.8,
        priceLevel: "£££",
        isOpen: true,
        availableTables: 12,
      ),
    ];

    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 16),
            _buildSearchAndFilter(context),
            const SizedBox(height: 32),
            _buildSectionHeader(context, "Upcoming Bookings"),
            const SizedBox(height: 16),
            _buildMyBookings(context, bookingController),
            const SizedBox(height: 32),
            _buildSectionHeader(context, "Booking History"),
            const SizedBox(height: 16),
            _buildBookingHistory(context, bookingController),
            const SizedBox(height: 100), 
          ],
        ),
      ),
    );
  }

  Widget _buildBookingHistory(BuildContext context, BookingController controller) {
    return Obx(() {
      final historyList = controller.bookingHistory.where((b) => b.status != "Cancelled").toList();
      
      if (historyList.isEmpty) {
        return const Center(
          child: Padding(
            padding: EdgeInsets.all(32.0),
            child: Text("No booking history available.", style: TextStyle(color: Colors.grey)),
          ),
        );
      }

      return ListView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        padding: const EdgeInsets.symmetric(horizontal: 24),
        itemCount: historyList.length,
        itemBuilder: (context, index) {
          final booking = historyList[index];
          return _buildBookingItem(context, booking, isHistory: true);
        },
      );
    });
  }

  Widget _buildMyBookings(BuildContext context, BookingController controller) {
    return Obx(() {
      if (controller.myBookings.isEmpty) {
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: const Color(0xFFF8FAFC),
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: const Color(0xFFF1F5F9)),
            ),
            child: const Center(
              child: Text(
                "You have no upcoming reservations.",
                style: TextStyle(color: Color(0xFF64748B), fontSize: 14),
              ),
            ),
          ),
        );
      }

      return ListView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        padding: const EdgeInsets.symmetric(horizontal: 24),
        itemCount: controller.myBookings.length,
        itemBuilder: (context, index) {
          final booking = controller.myBookings[index];
          return _buildBookingItem(context, booking);
        },
      );
    });
  }

  Widget _buildBookingItem(BuildContext context, UserBooking booking, {bool isHistory = false}) {
    Color statusColor = Colors.green;
    if (booking.status == "Cancelled") statusColor = Colors.red;
    if (booking.status == "Upcoming") statusColor = primaryColor;

    return GestureDetector(
      onTap: () => Get.to(() => BookingDetailsScreen(booking: booking), routeName: '/BookingDetailsScreen'),
      child: Container(
        margin: const EdgeInsets.only(bottom: 16),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: const Color(0xFFF1F5F9)),
          boxShadow: [
            BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 10, offset: const Offset(0, 4)),
          ],
        ),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: CustImageWidget(url: booking.restaurant.image, height: 70, width: 70, fit: BoxFit.cover),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          booking.restaurant.name,
                          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF1E293B)),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: statusColor.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          booking.status.toUpperCase(),
                          style: TextStyle(fontSize: 9, fontWeight: FontWeight.bold, color: statusColor),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    DateFormat('MMM d, yyyy').format(booking.date) + " • " + booking.timeSlot,
                    style: TextStyle(fontSize: 13, color: Colors.grey[600]),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Icon(Icons.people_outline, size: 14, color: Colors.grey[400]),
                      const SizedBox(width: 4),
                      Text("${booking.guests} Guests", style: TextStyle(fontSize: 12, color: Colors.grey[500])),
                      const SizedBox(width: 12),
                      Icon(Icons.chair_alt, size: 14, color: Colors.grey[400]),
                      const SizedBox(width: 4),
                      Flexible(
                        child: Text(
                          booking.table?.name ?? booking.tableArea ?? "Selected Table",
                          style: TextStyle(fontSize: 12, color: Colors.grey[500]),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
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
  }

  Widget _buildSearchAndFilter(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0),
      child: Row(
        children: [
          Expanded(
            child: Container(
              height: 56,
              padding: const EdgeInsets.symmetric(horizontal: 20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: const Color(0xFFF1F5F9)),
                boxShadow: [
                  BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 10, offset: const Offset(0, 4)),
                ],
              ),
              child: Row(
                children: [
                  const Icon(Icons.search, color: Colors.grey, size: 22),
                  const SizedBox(width: 12),
                  Expanded(
                    child: TextField(
                      decoration: InputDecoration(
                        hintText: "Search bookings...",
                        hintStyle: TextStyle(color: Colors.grey[400], fontSize: 14),
                        border: InputBorder.none,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(width: 16),
          Container(
            height: 56,
            width: 56,
            decoration: BoxDecoration(
              color: primaryColor.withOpacity(0.05),
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Icon(Icons.tune, color: primaryColor, size: 24),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(BuildContext context, String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0),
      child: Text(title, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Color(0xFF1E293B))),
    );
  }
}
