import 'package:aura_pos/screens/dashboard/controller/address_controller.dart';
import 'package:aura_pos/screens/dashboard/model/restaurant_model.dart';
import 'package:get/get.dart';

class DashboardController extends GetxController {
  var activeIndex = 0.obs;
  var selectedLocation = "Mayfair, London".obs;

  @override
  void onInit() {
    super.onInit();
    // Listen to AddressController changes
    final addressController = Get.put(AddressController());
    ever(addressController.addresses, (addresses) {
      final primary = addresses.firstWhereOrNull((a) => a.isDefault);
      if (primary != null) {
        selectedLocation.value = "${primary.title}: ${primary.street}";
      }
    });
    
    // Set initial value
    final primary = addressController.addresses.firstWhereOrNull((a) => a.isDefault);
    if (primary != null) {
      selectedLocation.value = "${primary.title}: ${primary.street}";
    }
  }
  var selectedExploreFilter = "ALL".obs;

  final List<String> locations = [
    "Mayfair, London",
    "Canary Wharf, London",
    "Shoreditch, London",
    "Chelsea, London",
  ];

  var exploreRestaurants = <Restaurant>[
    Restaurant(
      id: "2",
      name: "Skyline Grill & Bar",
      image: "https://images.unsplash.com/photo-1552566626-52f8b828add9?q=80&w=2070&auto=format&fit=crop",
      cuisine: "Modern European",
      location: "Canary Wharf",
      rating: 4.7,
      distance: 1.2,
      priceLevel: "££",
      isOpen: true,
      availableTables: 4,
    ),
    Restaurant(
      id: "3",
      name: "Nori Sushi Atelier",
      image: "https://images.unsplash.com/photo-1579027989536-b7b1f875659b?q=80&w=2070&auto=format&fit=crop",
      cuisine: "Japanese",
      location: "Shoreditch",
      rating: 4.5,
      distance: 2.1,
      priceLevel: "£££",
      isOpen: false,
      availableTables: 0,
    ),
  ].obs;

  void changeTab(int index) {
    activeIndex.value = index;
  }

  void updateLocation(String location) {
    selectedLocation.value = location;
  }

  void updateExploreFilter(String filter) {
    selectedExploreFilter.value = filter;
  }

  void toggleFavorite(String id) {
    int index = exploreRestaurants.indexWhere((r) => r.id == id);
    if (index != -1) {
      Restaurant r = exploreRestaurants[index];
      exploreRestaurants[index] = Restaurant(
        id: r.id,
        name: r.name,
        image: r.image,
        cuisine: r.cuisine,
        location: r.location,
        rating: r.rating,
        distance: r.distance,
        priceLevel: r.priceLevel,
        isOpen: r.isOpen,
        availableTables: r.availableTables,
        isFavorite: !r.isFavorite,
      );
    }
  }
}
