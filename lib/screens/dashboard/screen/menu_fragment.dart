import 'package:aura_pos/components/cached_image_widget.dart';
import 'package:aura_pos/screens/dashboard/component/cart_summary_badge.dart';
import 'package:aura_pos/screens/dashboard/controller/dashboard_controller.dart';
import 'package:aura_pos/screens/dashboard/controller/menu_controller.dart';
import 'package:aura_pos/screens/dashboard/screen/cart_screen.dart';
import 'package:aura_pos/screens/dashboard/screen/restaurant_menu_screen.dart';
import 'package:aura_pos/utils/colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class MenuFragment extends StatelessWidget {
  const MenuFragment({super.key});

  @override
  Widget build(BuildContext context) {
    final menuController = Get.put(FoodMenuController());
    final dashboardController = Get.find<DashboardController>();

    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 16),
                _buildSearchAndMic(context),
                const SizedBox(height: 24),
                _buildFoodItemFilters(context, menuController),
                const SizedBox(height: 32),
                _buildSectionHeader("Recommended for You"),
                const SizedBox(height: 16),
                _buildRecommendations(context, menuController),
                const SizedBox(height: 32),
                _buildSectionHeader("Daily Specials"),
                const SizedBox(height: 16),
                _buildDailySpecials(context, menuController),
                const SizedBox(height: 32),
                _buildSectionHeader("Chef's Choice"),
                const SizedBox(height: 16),
                _buildChefChoice(context, menuController),
                const SizedBox(height: 32),
                _buildSectionHeader("Beverages"),
                const SizedBox(height: 16),
                _buildBeverages(context, menuController),
                const SizedBox(height: 120), // More padding for the badge
              ],
            ),
          ),
          Obx(() => menuController.totalItems > 0
              ? Positioned(
                  bottom: 24,
                  left: 24,
                  right: 24,
                  child: CartSummaryBadge(
                    totalItems: menuController.totalItems,
                    subtotal: menuController.subtotal,
                    onTap: () => Get.to(() => const CartScreen()),
                  ),
                )
              : const SizedBox.shrink()),
        ],
      ),
    );
  }

  Widget _buildSearchAndMic(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0),
      child: Row(
        children: [
          Expanded(
            child: Container(
              height: 56,
              padding: const EdgeInsets.symmetric(horizontal: 20),
              decoration: BoxDecoration(
                color: const Color(0xFFF8FAFC),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                children: [
                  const Icon(Icons.search, color: Colors.grey, size: 22),
                  const SizedBox(width: 12),
                  Expanded(
                    child: TextField(
                      decoration: InputDecoration(
                        hintText: "Search food, drinks...",
                        hintStyle: TextStyle(color: Colors.grey[400], fontSize: 14),
                        border: InputBorder.none,
                      ),
                    ),
                  ),
                  Icon(Icons.mic_none_rounded, color: Colors.grey[600], size: 22),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFoodItemFilters(BuildContext context, FoodMenuController controller) {
    final List<Map<String, dynamic>> filters = [
      {'name': 'All', 'image': 'https://images.unsplash.com/photo-1546069901-ba9599a7e63c?q=80&w=1760&auto=format&fit=crop'},
      {'name': 'Pizza', 'image': 'https://images.unsplash.com/photo-1513104890138-7c749659a591?q=80&w=1760&auto=format&fit=crop'},
      {'name': 'Biryani', 'image': 'https://images.unsplash.com/photo-1589302168068-964664d93dc0?q=80&w=1760&auto=format&fit=crop'},
      {'name': 'Pav Bhaji', 'image': 'https://images.unsplash.com/photo-1606491956689-2ea84b725038?q=80&w=1760&auto=format&fit=crop'},
      {'name': 'Burger', 'image': 'https://images.unsplash.com/photo-1571091718767-18b5b1457add?q=80&w=1760&auto=format&fit=crop'},
    ];

    return SizedBox(
      height: 110,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: filters.length + 1,
        itemBuilder: (context, index) {
          if (index == filters.length) {
            return _buildSeeAllItem(context);
          }
          final filter = filters[index];
          return Obx(() {
            bool isSelected = controller.selectedCategory.value.toUpperCase() == filter['name'].toString().toUpperCase();
            return GestureDetector(
              onTap: () => controller.setSelectedCategory(filter['name'].toString().toUpperCase()),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10.0),
                child: Column(
                  children: [
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 300),
                      height: 64,
                      width: 64,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: isSelected ? primaryColor : Colors.transparent,
                          width: 3,
                        ),
                        boxShadow: isSelected
                            ? [BoxShadow(color: primaryColor.withOpacity(0.3), blurRadius: 10, offset: const Offset(0, 4))]
                            : [],
                        image: DecorationImage(image: NetworkImage(filter['image']), fit: BoxFit.cover),
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      filter['name'],
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                        color: isSelected ? primaryColor : const Color(0xFF64748B),
                      ),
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

  Widget _buildSeeAllItem(BuildContext context) {
    return GestureDetector(
      onTap: () => _showAllCategoriesBottomSheet(context),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10.0),
        child: Column(
          children: [
            Container(
              height: 64,
              width: 64,
              decoration: BoxDecoration(
                color: const Color(0xFFF1F5F9),
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.arrow_forward_ios, color: Color(0xFF64748B), size: 20),
            ),
            const SizedBox(height: 10),
            const Text("See All", style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500, color: Color(0xFF64748B))),
          ],
        ),
      ),
    );
  }

  void _showAllCategoriesBottomSheet(BuildContext context) {
    final List<Map<String, dynamic>> allFilters = [
      {'name': 'Pizza', 'image': 'https://images.unsplash.com/photo-1513104890138-7c749659a591?q=80&w=1760&auto=format&fit=crop'},
      {'name': 'Biryani', 'image': 'https://images.unsplash.com/photo-1589302168068-964664d93dc0?q=80&w=1760&auto=format&fit=crop'},
      {'name': 'Pav Bhaji', 'image': 'https://images.unsplash.com/photo-1606491956689-2ea84b725038?q=80&w=1760&auto=format&fit=crop'},
      {'name': 'Burger', 'image': 'https://images.unsplash.com/photo-1571091718767-18b5b1457add?q=80&w=1760&auto=format&fit=crop'},
      {'name': 'Pasta', 'image': 'https://images.unsplash.com/photo-1473093226795-af9932fe5855?q=80&w=1760&auto=format&fit=crop'},
      {'name': 'Sushi', 'image': 'https://images.unsplash.com/photo-1579871494447-9811cf80d66c?q=80&w=1760&auto=format&fit=crop'},
      {'name': 'Tacos', 'image': 'https://images.unsplash.com/photo-1565299585323-38d6b0865247?q=80&w=1760&auto=format&fit=crop'},
      {'name': 'Chinese', 'image': 'https://images.unsplash.com/photo-1525755662778-989d0524087e?q=80&w=1760&auto=format&fit=crop'},
      {'name': 'Steak', 'image': 'https://images.unsplash.com/photo-1546964124-0cce460f38ef?q=80&w=1760&auto=format&fit=crop'},
      {'name': 'Salad', 'image': 'https://images.unsplash.com/photo-1512621776951-a57141f2eefd?q=80&w=1760&auto=format&fit=crop'},
      {'name': 'Desserts', 'image': 'https://images.unsplash.com/photo-1563729784474-d77dbb933a9e?q=80&w=1760&auto=format&fit=crop'},
      {'name': 'Ice Cream', 'image': 'https://images.unsplash.com/photo-1501443762994-82bd5dace89a?q=80&w=1760&auto=format&fit=crop'},
      {'name': 'Juices', 'image': 'https://images.unsplash.com/photo-1600271886382-d51bd1c057c7?q=80&w=1760&auto=format&fit=crop'},
      {'name': 'Sandwich', 'image': 'https://images.unsplash.com/photo-1528735602780-2552fd46c7af?q=80&w=1760&auto=format&fit=crop'},
      {'name': 'Rolls', 'image': 'https://images.unsplash.com/photo-1534353473418-4cfa6c56fd38?q=80&w=1760&auto=format&fit=crop'},
      {'name': 'Soup', 'image': 'https://images.unsplash.com/photo-1547592166-23ac45744acd?q=80&w=1760&auto=format&fit=crop'},
      {'name': 'Seafood', 'image': 'https://images.unsplash.com/photo-1473093226795-af9932fe5855?q=80&w=1760&auto=format&fit=crop'},
      {'name': 'Healthy', 'image': 'https://images.unsplash.com/photo-1490645935967-10de6ba17061?q=80&w=1760&auto=format&fit=crop'},
      {'name': 'Lebanese', 'image': 'https://images.unsplash.com/photo-1541529086526-db283c563270?q=80&w=1760&auto=format&fit=crop'},
      {'name': 'Thai', 'image': 'https://images.unsplash.com/photo-1559339352-11d035aa65de?q=80&w=1760&auto=format&fit=crop'},
      {'name': 'Mexican', 'image': 'https://images.unsplash.com/photo-1565299624946-b28f40a0ae38?q=80&w=1760&auto=format&fit=crop'},
      {'name': 'Italian', 'image': 'https://images.unsplash.com/photo-1498579127080-c5aa7082337d?q=80&w=1760&auto=format&fit=crop'},
      {'name': 'French', 'image': 'https://images.unsplash.com/photo-1504185912330-c35d64879201?q=80&w=1760&auto=format&fit=crop'},
      {'name': 'Bakery', 'image': 'https://images.unsplash.com/photo-1509440159596-0249088772ff?q=80&w=1760&auto=format&fit=crop'},
    ];

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return Container(
          height: MediaQuery.of(context).size.height * 0.75,
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.only(topLeft: Radius.circular(32), topRight: Radius.circular(32)),
          ),
          child: Column(
            children: [
              const SizedBox(height: 12),
              Container(width: 40, height: 4, decoration: BoxDecoration(color: Colors.grey[300], borderRadius: BorderRadius.circular(2))),
              const Padding(
                padding: EdgeInsets.all(24.0),
                child: Text("All Categories", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Color(0xFF1E293B))),
              ),
              Expanded(
                child: GridView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 4,
                    mainAxisSpacing: 24,
                    crossAxisSpacing: 16,
                    childAspectRatio: 0.75,
                  ),
                  itemCount: allFilters.length,
                  itemBuilder: (context, index) {
                    final filter = allFilters[index];
                    return GestureDetector(
                      onTap: () {
                        Get.find<FoodMenuController>().setSelectedCategory(filter['name'].toString().toUpperCase());
                        Navigator.pop(context);
                      },
                      child: Column(
                        children: [
                          Container(
                            height: 60,
                            width: 60,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              image: DecorationImage(image: NetworkImage(filter['image']), fit: BoxFit.cover),
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            filter['name'],
                            style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Color(0xFF64748B)),
                            textAlign: TextAlign.center,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildRecommendations(BuildContext context, FoodMenuController controller) {
    return SizedBox(
      height: 260,
      child: GridView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 16,
          crossAxisSpacing: 16,
          childAspectRatio: 0.45,
        ),
        itemCount: controller.menuItems.length,
        itemBuilder: (context, index) {
          final item = controller.menuItems[index];
          return Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(24),
              boxShadow: [
                BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 15, offset: const Offset(0, 8)),
              ],
            ),
            child: Row(
              children: [
                Stack(
                  children: [
                    ClipRRect(
                      borderRadius: const BorderRadius.only(topLeft: Radius.circular(24), bottomLeft: Radius.circular(24)),
                      child: CustImageWidget(url: item.image, width: 100, height: double.infinity, fit: BoxFit.cover),
                    ),
                    if (item.tags.isNotEmpty)
                      Positioned(
                        top: 8,
                        left: 8,
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
                          decoration: BoxDecoration(color: Colors.orange, borderRadius: BorderRadius.circular(8)),
                          child: const Text("TOP", style: TextStyle(color: Colors.white, fontSize: 8, fontWeight: FontWeight.bold)),
                        ),
                      ),
                  ],
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          item.name,
                          style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Color(0xFF1E293B)),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 6),
                        Text(
                          "£${item.price.toStringAsFixed(2)}",
                          style: const TextStyle(fontSize: 16, color: primaryColor, fontWeight: FontWeight.bold),
                        ),
                        const Spacer(),
                        Obx(() {
                          int qty = controller.cartItems[item] ?? 0;
                          return qty == 0 
                            ? _buildAddBtn(onTap: () => controller.addToCart(item))
                            : _buildQtySelector(qty, 
                                onAdd: () => controller.addToCart(item), 
                                onRemove: () => controller.removeFromCart(item)
                              );
                        }),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 12),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildAddBtn({required VoidCallback onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: const Color(0xFFFFF7ED),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: primaryColor.withOpacity(0.3)),
        ),
        child: const Text(
          "ADD",
          style: TextStyle(color: primaryColor, fontSize: 11, fontWeight: FontWeight.bold, letterSpacing: 0.5),
        ),
      ),
    );
  }

  Widget _buildQtySelector(int qty, {required VoidCallback onAdd, required VoidCallback onRemove}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
      decoration: BoxDecoration(
        color: primaryColor,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          GestureDetector(
            onTap: onRemove,
            behavior: HitTestBehavior.opaque,
            child: const Icon(Icons.remove, color: Colors.white, size: 14),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Text("$qty", style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12)),
          ),
          GestureDetector(
            onTap: onAdd,
            behavior: HitTestBehavior.opaque,
            child: const Icon(Icons.add, color: Colors.white, size: 14),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Color(0xFF1E293B)),
          ),
          Text(
            "See all",
            style: TextStyle(fontSize: 12, color: Colors.grey[400], fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }

  Widget _buildDailySpecials(BuildContext context, FoodMenuController controller) {
    final specials = controller.menuItems.where((item) => item.category == "RECOMMENDED").toList();
    return SizedBox(
      height: 200,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: specials.length,
        itemBuilder: (context, index) {
          final item = specials[index];
          return Container(
            width: 280,
            margin: const EdgeInsets.symmetric(horizontal: 8),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(24),
              boxShadow: [
                BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 20, offset: const Offset(0, 10)),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Stack(
                  children: [
                    ClipRRect(
                      borderRadius: const BorderRadius.only(topLeft: Radius.circular(24), topRight: Radius.circular(24)),
                      child: CustImageWidget(url: item.image, height: 120, width: double.infinity, fit: BoxFit.cover),
                    ),
                    Positioned(
                      top: 12,
                      right: 12,
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(color: Colors.white.withOpacity(0.9), borderRadius: BorderRadius.circular(12)),
                        child: Text("£${item.price}", style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12, color: primaryColor)),
                      ),
                    ),
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.all(12),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(item.name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14), maxLines: 1, overflow: TextOverflow.ellipsis),
                            Text(item.tags.join(" • "), style: TextStyle(color: Colors.grey[500], fontSize: 10)),
                          ],
                        ),
                      ),
                      Obx(() {
                        int qty = controller.cartItems[item] ?? 0;
                        return qty == 0 
                          ? _buildAddBtn(onTap: () => controller.addToCart(item))
                          : _buildQtySelector(qty, onAdd: () => controller.addToCart(item), onRemove: () => controller.removeFromCart(item));
                      }),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildChefChoice(BuildContext context, FoodMenuController controller) {
    final chefChoice = controller.menuItems.where((item) => item.tags.contains("CHEF'S CHOICE")).toList();
    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: chefChoice.length,
      itemBuilder: (context, index) {
        final item = chefChoice[index];
        return Container(
          margin: const EdgeInsets.only(bottom: 16),
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: const Color(0xFFF8FAFC),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: CustImageWidget(url: item.image, height: 70, width: 70, fit: BoxFit.cover),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(item.name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                    const SizedBox(height: 4),
                    Text(item.description, style: TextStyle(color: Colors.grey[500], fontSize: 11), maxLines: 1, overflow: TextOverflow.ellipsis),
                    const SizedBox(height: 4),
                    Text("£${item.price}", style: const TextStyle(color: primaryColor, fontWeight: FontWeight.bold, fontSize: 14)),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Obx(() {
                int qty = controller.cartItems[item] ?? 0;
                return qty == 0 
                  ? _buildAddBtn(onTap: () => controller.addToCart(item))
                  : _buildQtySelector(qty, onAdd: () => controller.addToCart(item), onRemove: () => controller.removeFromCart(item));
              }),
            ],
          ),
        );
      },
    );
  }

  Widget _buildBeverages(BuildContext context, FoodMenuController controller) {
    final drinks = controller.menuItems.where((item) => item.category == "DRINKS").toList();
    return SizedBox(
      height: 180,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: drinks.length,
        itemBuilder: (context, index) {
          final item = drinks[index];
          return Container(
            width: 140,
            margin: const EdgeInsets.symmetric(horizontal: 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: CustImageWidget(url: item.image, height: 120, width: 140, fit: BoxFit.cover),
                ),
                const SizedBox(height: 8),
                Text(item.name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13), maxLines: 1, overflow: TextOverflow.ellipsis),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("£${item.price}", style: const TextStyle(color: primaryColor, fontWeight: FontWeight.bold, fontSize: 12)),
                    GestureDetector(
                      onTap: () => controller.addToCart(item),
                      child: Container(
                        padding: const EdgeInsets.all(4),
                        decoration: const BoxDecoration(color: primaryColor, shape: BoxShape.circle),
                        child: const Icon(Icons.add, color: Colors.white, size: 14),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _infoChip(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, size: 16, color: const Color(0xFF94A3B8)),
        const SizedBox(width: 6),
        Text(text, style: const TextStyle(color: Color(0xFF94A3B8), fontSize: 11, fontWeight: FontWeight.w500)),
      ],
    );
  }
}
