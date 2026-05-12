import 'package:aura_pos/screens/dashboard/model/restaurant_model.dart';
import 'package:get/get.dart';

class BranchController extends GetxController {
  var branches = <Restaurant>[].obs;
  var selectedBranch = Rxn<Restaurant>();

  @override
  void onInit() {
    super.onInit();
    // Initialize with mock data
    branches.addAll([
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
      Restaurant(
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
      Restaurant(
        id: "3",
        name: "Nori Sushi Atelier",
        image: "https://images.unsplash.com/photo-1579027989536-b7b1f875659b?q=80&w=2070&auto=format&fit=crop",
        cuisine: "Japanese",
        location: "Shoreditch, London",
        rating: 4.5,
        distance: 2.1,
        priceLevel: "£££",
        isOpen: false,
        availableTables: 0,
      ),
      Restaurant(
        id: "4",
        name: "Aura Chelsea",
        image: "https://images.unsplash.com/photo-1514362545857-3bc16c4c7d1b?q=80&w=2070&auto=format&fit=crop",
        cuisine: "Fine Dining",
        location: "Chelsea, London",
        rating: 4.8,
        distance: 3.5,
        priceLevel: "£££",
        isOpen: true,
        availableTables: 8,
      ),
    ]);
    selectedBranch.value = branches[0];
  }

  void selectBranch(Restaurant branch) {
    selectedBranch.value = branch;
  }
}
