import 'package:aura_pos/components/cached_image_widget.dart';
import 'package:aura_pos/locale/base_language.dart';
import 'package:aura_pos/screens/dashboard/controller/menu_controller.dart';
import 'package:aura_pos/screens/dashboard/model/menu_item_model.dart';
import 'package:aura_pos/utils/colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BookingFragment extends StatelessWidget {
  const BookingFragment({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(FoodMenuController());

    return Stack(
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSearchHeader(context),
            const SizedBox(height: 16),
            _buildCategoryChips(context, controller),
            const SizedBox(height: 16),
            Expanded(
              child: Obx(() {
                final currentCategory = controller.selectedCategory.value;
                final items = controller.filteredItems;
                
                return ListView(
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
                  children: [
                    if (currentCategory == "ALL" || currentCategory == "RECOMMENDED") ...[
                      _buildSectionHeader(context, BaseLanguage.of(context).lblRecommended),
                      ...items
                          .where((item) => item.category == "RECOMMENDED")
                          .map((item) => _buildFoodItem(context, item, controller)),
                      const SizedBox(height: 24),
                    ],
                    if (currentCategory == "ALL" || currentCategory == "STARTERS") ...[
                      _buildSectionHeader(context, BaseLanguage.of(context).lblStarters),
                      ...items
                          .where((item) => item.category == "STARTERS")
                          .map((item) => _buildFoodItem(context, item, controller)),
                      const SizedBox(height: 24),
                    ],
                    if (currentCategory == "ALL" || currentCategory == "MAINS") ...[
                      _buildSectionHeader(context, BaseLanguage.of(context).lblMains),
                      ...items
                          .where((item) => item.category == "MAINS")
                          .map((item) => _buildFoodItem(context, item, controller)),
                      const SizedBox(height: 24),
                    ],
                    if (currentCategory == "ALL" || currentCategory == "DESSERTS") ...[
                      _buildSectionHeader(context, BaseLanguage.of(context).lblDesserts),
                      ...items
                          .where((item) => item.category == "DESSERTS")
                          .map((item) => _buildFoodItem(context, item, controller)),
                    ],
                    const SizedBox(height: 100), 
                  ],
                );
              }),
            ),
          ],
        ),
        Obx(() => controller.totalItems > 0
            ? Positioned(
                bottom: 16,
                left: 24,
                right: 24,
                child: _buildCartSummary(context, controller),
              )
            : const SizedBox.shrink()),
      ],
    );
  }

  Widget _buildSearchHeader(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 8.0),
      child: Row(
        children: [
          Expanded(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: const Color(0xFFF9FAFB),
                borderRadius: BorderRadius.circular(16),
              ),
              child: TextField(
                decoration: InputDecoration(
                  icon: const Icon(Icons.search, color: Colors.grey, size: 20),
                  hintText: BaseLanguage.of(context).lblSearchMenu,
                  hintStyle: const TextStyle(color: Colors.grey, fontSize: 14),
                  border: InputBorder.none,
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFFF9FAFB),
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Icon(Icons.tune, color: primaryColor, size: 20),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryChips(BuildContext context, FoodMenuController controller) {
    final categories = ["ALL", "STARTERS", "MAINS", "DESSERTS"];

    return SizedBox(
      height: 40,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: categories.length,
        itemBuilder: (context, index) {
          return Obx(() {
            bool isSelected = controller.selectedCategory.value == categories[index];
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: ChoiceChip(
                label: Text(
                  categories[index] == "ALL" ? BaseLanguage.of(context).lblAll : categories[index],
                  style: TextStyle(
                    color: isSelected ? Colors.white : Colors.grey[600],
                    fontWeight: FontWeight.bold,
                    fontSize: 10,
                  ),
                ),
                selected: isSelected,
                selectedColor: primaryColor,
                backgroundColor: const Color(0xFFF9FAFB),
                elevation: 0,
                pressElevation: 0,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                onSelected: (selected) {
                  controller.setSelectedCategory(categories[index]);
                },
              ),
            );
          });
        },
      ),
    );
  }

  Widget _buildSectionHeader(BuildContext context, String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0, top: 8.0),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.bold,
          color: Color(0xFF94A3B8),
          letterSpacing: 1,
        ),
      ),
    );
  }

  Widget _buildFoodItem(BuildContext context, MenuItem item, FoodMenuController controller) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Row(
        children: [
          CustImageWidget(
            url: item.image,
            height: 90,
            width: 90,
            borderRadius: 20,
            fit: BoxFit.cover,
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
                        item.name,
                        style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    _typeIndicator(item.type),
                  ],
                ),
                Text(
                  item.description,
                  style: TextStyle(fontSize: 11, color: Colors.grey[400]),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Text(
                          "\$${item.price.toStringAsFixed(2)}",
                          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: primaryColor),
                        ),
                        if (item.oldPrice != null) ...[
                          const SizedBox(width: 8),
                          Text(
                            "\$${item.oldPrice!.toStringAsFixed(2)}",
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.grey[300],
                              decoration: TextDecoration.lineThrough,
                            ),
                          ),
                        ]
                      ],
                    ),
                    GestureDetector(
                      onTap: () => controller.addToCart(item),
                      child: Container(
                        padding: const EdgeInsets.all(6),
                        decoration: BoxDecoration(
                          color: primaryColor,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: const Icon(Icons.add, color: Colors.white, size: 20),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _typeIndicator(FoodType type) {
    Color color = type == FoodType.veg ? Colors.green : (type == FoodType.nonVeg ? Colors.red : Colors.greenAccent);
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        border: Border.all(color: color.withOpacity(0.5), width: 1),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Icon(Icons.circle, color: color, size: 8),
    );
  }

  Widget _buildCartSummary(BuildContext context, FoodMenuController controller) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: primaryColor.withOpacity(0.9),
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: primaryColor.withOpacity(0.3),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Row(
        children: [
          Stack(
            clipBehavior: Clip.none,
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(Icons.shopping_basket_outlined, color: Colors.white, size: 28),
              ),
              Positioned(
                top: -8,
                right: -8,
                child: Container(
                  padding: const EdgeInsets.all(6),
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                  ),
                  child: Text(
                    "${controller.totalItems}",
                    style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: primaryColor),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(width: 16),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                BaseLanguage.of(context).lblViewOrder,
                style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.white),
              ),
              Text(
                BaseLanguage.of(context).lblFromMainKitchen,
                style: const TextStyle(fontSize: 9, color: Colors.white70),
              ),
            ],
          ),
          const Spacer(),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                BaseLanguage.of(context).lblSubtotal,
                style: const TextStyle(fontSize: 10, color: Colors.white70),
              ),
              Text(
                "\$${controller.subtotal.toStringAsFixed(2)}",
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
