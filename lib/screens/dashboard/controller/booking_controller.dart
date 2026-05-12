import 'package:aura_pos/screens/dashboard/model/restaurant_model.dart';
import 'package:aura_pos/screens/booking/model/booking_models.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class UserBooking {
  final String id;
  final Restaurant restaurant;
  final RestaurantTable? table;
  final String? tableArea;
  final DateTime date;
  final String timeSlot;
  final int guests;
  final String status;
  final List<DecorationService> selectedDecorations;
  final String specialRequest;
  final String paymentMethod;

  UserBooking({
    required this.id,
    required this.restaurant,
    this.table,
    this.tableArea,
    required this.date,
    required this.timeSlot,
    required this.guests,
    this.status = "Upcoming",
    this.selectedDecorations = const [],
    this.specialRequest = "",
    this.paymentMethod = "DIRECT",
  });
}

class BookingController extends GetxController {
  var selectedRestaurant = Rxn<Restaurant>();
  var selectedDate = DateTime.now().obs;
  var guestCount = 2.obs;
  var selectedTimeSlot = "19:00".obs;
  var selectedOccasion = "Other".obs;
  var specialRequestController = "".obs;
  var selectedPaymentMethod = "WALLET".obs;

  var floors = <Floor>[].obs;
  var selectedFloor = Rxn<Floor>();
  var selectedTable = Rxn<RestaurantTable>();
  var selectedDecorations = <DecorationService>[].obs;

  final List<DecorationService> decorations = [
    DecorationService(id: "1", name: "Birthday Decoration", price: 25.0),
    DecorationService(id: "2", name: "Anniversary Decoration", price: 30.0),
    DecorationService(id: "3", name: "Flower Decoration", price: 20.0),
    DecorationService(id: "4", name: "Candle Light Decoration", price: 15.0),
    DecorationService(id: "5", name: "Balloon Decoration", price: 10.0),
    DecorationService(id: "6", name: "Custom Cake", price: 40.0),
    DecorationService(id: "7", name: "Photographer", price: 50.0),
  ];

  var myBookings = <UserBooking>[].obs;
  var bookingHistory = <UserBooking>[].obs;

  final List<String> occasions = ["Birthday", "Anniversary Celebration", "Business", "Date Night", "Other"];
  
  final List<String> afternoonSlots = ["12:00", "12:30", "13:00", "13:30", "14:00", "14:30"];
  final List<String> eveningSlots = ["18:00", "18:30", "19:00", "19:30", "20:00", "20:30", "21:00"];

  @override
  void onInit() {
    super.onInit();
    _loadMockData();
  }

  void _loadMockData() {
    floors.value = [
      Floor(name: "Ground Floor", tables: [
        RestaurantTable(id: "G1", name: "Table 01", seats: 2, features: ["Window Side"]),
        RestaurantTable(id: "G2", name: "Table 02", seats: 4),
        RestaurantTable(id: "G3", name: "Table 03", seats: 2, features: ["Quiet Area"]),
        RestaurantTable(id: "G4", name: "Table 04", seats: 6, features: ["Large Group"]),
      ]),
      Floor(name: "First Floor", tables: [
        RestaurantTable(id: "F1", name: "Table 11", seats: 4, features: ["Balcony View"]),
        RestaurantTable(id: "F2", name: "Table 12", seats: 2),
        RestaurantTable(id: "F3", name: "Table 13", seats: 4),
      ]),
      Floor(name: "Roof Top", tables: [
        RestaurantTable(id: "R1", name: "Table 21", seats: 2, features: ["Sky View"]),
        RestaurantTable(id: "R2", name: "Table 22", seats: 4, features: ["Corner"]),
      ]),
    ];
    selectedFloor.value = floors.first;

    bookingHistory.value = [
      UserBooking(
        id: "BK100",
        restaurant: Restaurant(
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
        date: DateTime.now().subtract(const Duration(days: 5)),
        timeSlot: "20:00",
        guests: 2,
        status: "Completed",
      ),
      UserBooking(
        id: "BK99",
        restaurant: Restaurant(
          id: "2",
          name: "Skyline Grill & Bar",
          image: "https://images.unsplash.com/photo-1552566626-52f8b828add9?q=80&w=2070&auto=format&fit=crop",
          cuisine: "Modern European",
          location: "Canary Wharf, London",
          rating: 4.7,
          distance: 1.2,
          priceLevel: "££",
          isOpen: true,
          availableTables: 4,
        ),
        date: DateTime.now().subtract(const Duration(days: 12)),
        timeSlot: "19:30",
        guests: 4,
        status: "Cancelled",
      ),
      UserBooking(
        id: "BK88",
        restaurant: Restaurant(
          id: "3",
          name: "Nori Sushi Atelier",
          image: "https://images.unsplash.com/photo-1579871494447-9811cf80d66c?q=80&w=2070&auto=format&fit=crop",
          cuisine: "Japanese Fine Dining",
          location: "Shoreditch, London",
          rating: 4.8,
          distance: 1.5,
          priceLevel: "£££",
          isOpen: true,
          availableTables: 6,
        ),
        date: DateTime.now().subtract(const Duration(days: 20)),
        timeSlot: "21:00",
        guests: 2,
        status: "Completed",
      ),
      UserBooking(
        id: "BK77",
        restaurant: Restaurant(
          id: "4",
          name: "Aura Chelsea",
          image: "https://images.unsplash.com/photo-1514362545857-3bc16c4c7d1b?q=80&w=2070&auto=format&fit=crop",
          cuisine: "Modern British",
          location: "Chelsea, London",
          rating: 4.6,
          distance: 2.1,
          priceLevel: "£££",
          isOpen: true,
          availableTables: 8,
        ),
        date: DateTime.now().subtract(const Duration(days: 35)),
        timeSlot: "18:30",
        guests: 6,
        status: "Completed",
        tableArea: "Private Room",
      ),
    ];
  }

  void initBooking(Restaurant restaurant) {
    selectedRestaurant.value = restaurant;
    selectedDate.value = DateTime.now();
    guestCount.value = 2;
    selectedTimeSlot.value = "19:00";
    selectedOccasion.value = "Other";
    selectedTable.value = null;
    selectedDecorations.clear();
    specialRequestController.value = "";
  }

  void updateDate(DateTime date) {
    selectedDate.value = date;
  }

  void updateGuests(int count) {
    if (count > 0 && count <= 20) {
      guestCount.value = count;
    }
  }

  void updateTimeSlot(String slot) {
    selectedTimeSlot.value = slot;
  }

  void updateOccasion(String occasion) {
    selectedOccasion.value = occasion;
  }

  void toggleDecoration(DecorationService decoration) {
    if (selectedDecorations.contains(decoration)) {
      selectedDecorations.remove(decoration);
    } else {
      selectedDecorations.add(decoration);
    }
  }

  double get decorationTotal => selectedDecorations.fold(0, (sum, item) => sum + item.price);

  void confirmBooking() {
    if (selectedRestaurant.value != null) {
      final newBooking = UserBooking(
        id: "BK${myBookings.length + 101}",
        restaurant: selectedRestaurant.value!,
        table: selectedTable.value,
        date: selectedDate.value,
        timeSlot: selectedTimeSlot.value,
        guests: guestCount.value,
        selectedDecorations: List.from(selectedDecorations),
        specialRequest: specialRequestController.value,
        paymentMethod: selectedDecorations.isNotEmpty ? selectedPaymentMethod.value : "DIRECT",
      );
      myBookings.add(newBooking);
      Get.back(); // Close dialog/screen
      Get.snackbar("Success", "Table booked successfully!");
    }
  }

  List<DateTime> get availableDates {
    return List.generate(30, (index) => DateTime.now().add(Duration(days: index)));
  }

  String get formattedSelectedDate {
    return DateFormat('MMMM yyyy').format(selectedDate.value);
  }

  int get totalTablesCount => floors.fold(0, (sum, floor) => sum + floor.tables.length);
  int get availableTablesCount => floors.fold(0, (sum, floor) => sum + floor.tables.where((t) => t.isAvailable).length);

  void cancelBooking(UserBooking booking) {
    bool hasPaidServices = booking.selectedDecorations.isNotEmpty;

    Get.dialog(
      AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text("Cancel Booking", style: TextStyle(fontWeight: FontWeight.bold)),
        content: Text(
          hasPaidServices
              ? "Are you sure you want to cancel this booking? Please note that the money paid for decorations and services will not be refunded."
              : "Are you sure you want to cancel this reservation?",
          style: TextStyle(color: Colors.grey[600], fontSize: 14),
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: const Text("No", style: TextStyle(color: Colors.grey, fontWeight: FontWeight.bold)),
          ),
          TextButton(
            onPressed: () {
              myBookings.removeWhere((b) => b.id == booking.id);
              Get.back(); // Close dialog
              if (Get.currentRoute == '/BookingDetailsScreen') {
                Get.back(); // Close details screen if it's open
              }
              Get.snackbar(
                "Booking Cancelled",
                "Your reservation has been successfully cancelled.",
                snackPosition: SnackPosition.BOTTOM,
                backgroundColor: Colors.red,
                colorText: Colors.white,
              );
            },
            child: const Text("Yes, Cancel", style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }
}
