import 'package:get/get.dart';
import '../model/menu_item_model.dart';

class FoodMenuController extends GetxController {
  var selectedCategory = "ALL".obs;
  var cartItems = <MenuItem, int>{}.obs;

  final List<MenuItem> menuItems = [
    // Today's Specials (using RECOMMENDED category)
    MenuItem(
      id: 1,
      name: "A5 Wagyu Beef Carpaccio",
      description: "Ultra-premium wagyu, white truffle essence, 24-month aged parmesan, baby arugula.",
      price: 34.00,
      image: "https://images.unsplash.com/photo-1544025162-d76694265947?q=80&w=2069&auto=format&fit=crop",
      type: FoodType.nonVeg,
      category: "RECOMMENDED",
      tags: ["CHEF'S CHOICE", "GLUTEN-FREE"],
      isPreOrder: true,
    ),
    MenuItem(
      id: 2,
      name: "Pan-Seared U10 Diver Scallops",
      description: "Saffron-infused pea purée, crispy prosciutto, micro-cilantro garnish.",
      price: 29.50,
      image: "https://images.unsplash.com/photo-1599487488170-d11ec9c172f0?q=80&w=1827&auto=format&fit=crop",
      type: FoodType.nonVeg,
      category: "RECOMMENDED",
      tags: ["CHEF'S CHOICE"],
      isPreOrder: true,
    ),
    MenuItem(
      id: 3,
      name: "Crispy Buffalo Cauliflower",
      description: "Tempura cauliflower, spicy glaze, vegan ranch.",
      price: 14.00,
      image: "https://images.unsplash.com/photo-1512621776951-a57141f2eefd?q=80&w=2070&auto=format&fit=crop",
      type: FoodType.vegan,
      category: "STARTERS",
      tags: ["VEGAN", "JAIN"],
      isPreOrder: false,
    ),
    // Additional items to fill space
    MenuItem(
      id: 4,
      name: "Wild Mushroom Risotto",
      description: "Carnaroli rice, porcini, truffle oil, parmesan, micro-herbs.",
      price: 24.00,
      image: "https://images.unsplash.com/photo-1476124369491-e7addf5db371?q=80&w=2070&auto=format&fit=crop",
      type: FoodType.veg,
      category: "MAINS",
      tags: ["CHEF'S CHOICE"],
      isPreOrder: true,
    ),
    MenuItem(
      id: 5,
      name: "Double Cheese Margherita",
      description: "Classic pizza with extra mozzarella and fresh basil.",
      price: 18.00,
      image: "https://images.unsplash.com/photo-1574071318508-1cdbad80ad38?q=80&w=2070&auto=format&fit=crop",
      type: FoodType.veg,
      category: "PIZZA",
      tags: ["BEST SELLER"],
      isPreOrder: false,
    ),
    MenuItem(
      id: 6,
      name: "Hyderabadi Chicken Biryani",
      description: "Authentic spicy biryani served with raita.",
      price: 22.00,
      image: "https://images.unsplash.com/photo-1563379091339-03b21bc4a4f8?q=80&w=2070&auto=format&fit=crop",
      type: FoodType.nonVeg,
      category: "BIRYANI",
      tags: ["SPICY"],
      isPreOrder: false,
    ),
    MenuItem(
      id: 7,
      name: "Butter Pav Bhaji",
      description: "Mashed vegetable curry served with buttered buns.",
      price: 12.00,
      image: "https://images.unsplash.com/photo-1626132646529-500637532537?q=80&w=2070&auto=format&fit=crop",
      type: FoodType.veg,
      category: "PAV BHAJI",
      tags: ["MUST TRY"],
      isPreOrder: false,
    ),
    MenuItem(
      id: 8,
      name: "Classic Cheese Burger",
      description: "Juicy beef patty with cheddar cheese and special sauce.",
      price: 15.00,
      image: "https://images.unsplash.com/photo-1568901346375-23c9450c58cd?q=80&w=1760&auto=format&fit=crop",
      type: FoodType.nonVeg,
      category: "BURGER",
      tags: ["KIDS CHOICE"],
      isPreOrder: false,
    ),
    MenuItem(
      id: 9,
      name: "Vintage Old Fashioned",
      description: "Bourbon, sugar, bitters, and a twist of orange peel.",
      price: 16.00,
      image: "https://images.unsplash.com/photo-1514362545857-3bc16c4c7d1b?q=80&w=1760&auto=format&fit=crop",
      type: FoodType.veg,
      category: "DRINKS",
      tags: ["SIGNATURE", "ALCOHOL"],
      isPreOrder: false,
    ),
    MenuItem(
      id: 10,
      name: "Passion Fruit Martini",
      description: "Fresh passion fruit, vodka, lime, and vanilla.",
      price: 14.50,
      image: "https://images.unsplash.com/photo-1536935338788-846bb9981813?q=80&w=1760&auto=format&fit=crop",
      type: FoodType.veg,
      category: "DRINKS",
      tags: ["POPULAR"],
      isPreOrder: false,
    ),
  ];

  void setSelectedCategory(String category) {
    selectedCategory.value = category;
  }

  void addToCart(MenuItem item) {
    if (cartItems.containsKey(item)) {
      cartItems[item] = cartItems[item]! + 1;
    } else {
      cartItems[item] = 1;
    }
  }

  void removeFromCart(MenuItem item) {
    if (cartItems.containsKey(item)) {
      if (cartItems[item] == 1) {
        cartItems.remove(item);
      } else {
        cartItems[item] = cartItems[item]! - 1;
      }
    }
  }

  var isUsingPoints = false.obs;
  var selectedPaymentMethod = "RAZORPAY".obs;
  var voucherCode = "".obs;
  var voucherDiscountValue = 0.0.obs;

  void applyVoucher(String code) {
    if (code.toUpperCase() == "AURA50") {
      voucherCode.value = code.toUpperCase();
      voucherDiscountValue.value = 5.0; // £5 discount
      Get.snackbar("Success", "Voucher applied! £5.00 discount added.");
    } else if (code.toUpperCase() == "SAVE10") {
      voucherCode.value = code.toUpperCase();
      voucherDiscountValue.value = subtotal * 0.1; // 10% discount
      Get.snackbar("Success", "Voucher applied! 10% discount added.");
    } else {
      Get.snackbar("Invalid Code", "Please enter a valid voucher code");
    }
  }

  void removeVoucher() {
    voucherCode.value = "";
    voucherDiscountValue.value = 0.0;
  }

  int get totalItems => cartItems.values.fold(0, (sum, count) => sum + count);

  double get subtotal => cartItems.entries.fold(0, (sum, entry) => sum + (entry.key.price * entry.value));

  double get pointsDiscount {
    if (!isUsingPoints.value) return 0.0;
    // Assume each point is worth £0.01. Let's cap discount at 20% of subtotal.
    double discountValue = 2450 * 0.01; // Using the points from Profile (2450)
    double maxDiscount = subtotal * 0.2;
    return discountValue.clamp(0.0, maxDiscount);
  }

  double get total {
    double base = subtotal - pointsDiscount - voucherDiscountValue.value;
    if (base < 0) base = 0;
    return base + (base * 0.05);
  }

  List<MenuItem> get filteredItems {
    if (selectedCategory.value == "ALL") return menuItems;
    return menuItems.where((item) => item.category == selectedCategory.value).toList();
  }
}
