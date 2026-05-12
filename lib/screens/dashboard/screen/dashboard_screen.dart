import 'package:aura_pos/components/cached_image_widget.dart';
import 'package:aura_pos/locale/base_language.dart';
import 'package:aura_pos/screens/dashboard/controller/branch_controller.dart';
import 'package:aura_pos/screens/dashboard/screen/branch_selection_screen.dart';
import 'package:aura_pos/screens/dashboard/controller/dashboard_controller.dart';
import 'package:aura_pos/screens/dashboard/controller/profile_controller.dart';
import 'package:aura_pos/screens/dashboard/fragments/booking_discovery_fragment.dart';
import 'package:aura_pos/screens/dashboard/screen/menu_fragment.dart';
import 'package:aura_pos/screens/dashboard/screen/profile_fragment.dart';
import 'package:aura_pos/screens/dashboard/model/restaurant_model.dart';
import 'package:aura_pos/screens/dashboard/screen/table_booking_screen.dart';
import 'package:aura_pos/utils/colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(DashboardController());
    final branchController = Get.put(BranchController());
    
    final mockRestaurant = Restaurant(
      id: "1",
      name: "Aura Fine Dining",
      image: "https://images.unsplash.com/photo-1517248135467-4c7edcad34c4?q=80&w=2070&auto=format&fit=crop",
      cuisine: "Lounge & Bar",
      location: "Mayfair, London",
      rating: 4.9,
      distance: 0.8,
      priceLevel: "£££",
      isOpen: true,
      availableTables: 12,
    );

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Obx(() {
          if (controller.activeIndex.value == 0) {
            return SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                   _buildHeader(context, controller, branchController),
                  const SizedBox(height: 24),
                  _buildFeaturedBanner(context, mockRestaurant),
                  const SizedBox(height: 24),
                  _buildCategories(context),
                  const SizedBox(height: 32),
                  _buildActiveOrder(context),
                  const SizedBox(height: 32),
                  _buildLoyaltyCard(context),
                  const SizedBox(height: 32),
                  _buildUpcomingReservations(context),
                  const SizedBox(height: 32),
                  _buildBookNow(context, mockRestaurant),
                  const SizedBox(height: 100), // Bottom padding for Nav Bar
                ],
              ),
            );
          } else if (controller.activeIndex.value == 1) {
            return const BookingDiscoveryFragment();
          } else if (controller.activeIndex.value == 2) {
            return const MenuFragment();
          } else if (controller.activeIndex.value == 3) {
            return const ProfileFragment();
          } else {
            return const Center(child: Text("Tab 5"));
          }
        }),
      ),
      bottomNavigationBar: _buildBottomNavBar(context, controller),
    );
  }

  Widget _buildHeader(BuildContext context, DashboardController controller, BranchController branchController) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
      child: Row(
        children: [
          // Location Icon
          Container(
            height: 48,
            width: 48,
            decoration: BoxDecoration(
              color: primaryColor.withOpacity(0.05),
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.location_on, color: primaryColor, size: 24),
          ),
          const SizedBox(width: 12),
          // Location Text
          Expanded(
            child: GestureDetector(
              onTap: () => Get.to(() => const BranchSelectionScreen(), transition: Transition.downToUp, fullscreenDialog: true),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "SELECTED BRANCH",
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                      color: const Color(0xFF94A3B8), // Slate grey
                      letterSpacing: 1.2,
                    ),
                  ),
                  Row(
                    children: [
                      Flexible(
                        child: Obx(() => Text(
                              branchController.selectedBranch.value?.name ?? "Select Branch",
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF1E293B), // Dark slate
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            )),
                      ),
                      const SizedBox(width: 4),
                      const Icon(Icons.keyboard_arrow_down, size: 16, color: primaryColor),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(width: 16),
          // Notification Bell
          Container(
            height: 48,
            width: 48,
            decoration: BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
              border: Border.all(color: const Color(0xFFF1F5F9)),
            ),
            child: const Icon(Icons.notifications, color: primaryColor, size: 24),
          ),
          const SizedBox(width: 8),
          // Profile Photo
          GestureDetector(
            onTap: () => controller.changeTab(3),
            child: Obx(() => CustImageWidget(
              url: Get.find<ProfileController>().profilePic.value,
              height: 48,
              width: 48,
              circle: true,
              fit: BoxFit.cover,
            )),
          ),
        ],
      ),
    );
  }

  Widget _buildFeaturedBanner(BuildContext context, Restaurant restaurant) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0),
      child: Container(
        width: double.infinity,
        constraints: const BoxConstraints(minHeight: 220),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24),
        ),
        child: Stack(
          children: [
            Positioned.fill(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(24),
                child: const CustImageWidget(
                  url: "https://images.unsplash.com/photo-1519708227418-c8fd9a32b7a2?q=80&w=2070&auto=format&fit=crop", 
                  fit: BoxFit.cover,
                ),
              ),
            ),
            Positioned.fill(
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(24),
                  gradient: LinearGradient(
                    begin: Alignment.bottomRight,
                    colors: [
                      Colors.black.withOpacity(0.8),
                      Colors.transparent,
                    ],
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.9),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: const [
                        Icon(Icons.timer_outlined, size: 12, color: primaryColor),
                        SizedBox(width: 4),
                        Text(
                          "LIMITED TIME",
                          style: TextStyle(
                            fontSize: 9,
                            fontWeight: FontWeight.bold,
                            color: primaryColor,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    "Mediterranean\nPan-Seared Sea Bass",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 12,
                    runSpacing: 12,
                    children: [
                      ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          backgroundColor: primaryColor,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: const [
                            Text("View Specials", style: TextStyle(fontSize: 12, color: Colors.white)),
                            SizedBox(width: 8),
                            Icon(Icons.arrow_forward, size: 14, color: Colors.white),
                          ],
                        ),
                      ),
                      OutlinedButton(
                        onPressed: () => Get.to(() => TableBookingScreen(restaurant: restaurant)),
                        style: OutlinedButton.styleFrom(
                          side: const BorderSide(color: Colors.white, width: 1.5),
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: const Text("Book Table", style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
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

  Widget _buildCategories(BuildContext context) {
    final categories = [
      {'name': BaseLanguage.of(context).lblStarters, 'icon': Icons.flatware},
      {'name': BaseLanguage.of(context).lblMains, 'icon': Icons.restaurant_menu},
      {'name': BaseLanguage.of(context).lblDesserts, 'icon': Icons.icecream_outlined},
      {'name': BaseLanguage.of(context).lblDrinks, 'icon': Icons.local_bar},
      {'name': BaseLanguage.of(context).lblSides, 'icon': Icons.bakery_dining},
    ];

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                BaseLanguage.of(context).lblBrowseCategories,
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              Text(
                BaseLanguage.of(context).lblSeeAll,
                style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.grey[400]),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        SizedBox(
          height: 110,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: categories.length,
            itemBuilder: (context, index) {
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                child: Column(
                  children: [
                    Container(
                      height: 70,
                      width: 70,
                      decoration: BoxDecoration(
                        color: const Color(0xFFF9FAFB),
                        borderRadius: BorderRadius.circular(35),
                      ),
                      child: Icon(categories[index]['icon'] as IconData, color: primaryColor, size: 28),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      categories[index]['name'] as String,
                      style: TextStyle(
                        fontSize: 9,
                        fontWeight: FontWeight.bold,
                        color: Colors.grey[600],
                        letterSpacing: 0.8,
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildActiveOrder(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                BaseLanguage.of(context).lblActiveOrder,
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              Text(
                BaseLanguage.of(context).lblTrackLive,
                style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: primaryColor),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(24),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.04),
                  blurRadius: 20,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            child: Column(
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: const Color(0xFFFFF7ED),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: const Icon(Icons.restaurant, color: primaryColor, size: 24),
                    ),
                    const SizedBox(width: 16),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          "Truffle Risotto & Barolo",
                          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                        ),
                        Text(
                          "Estimated arrival: 12 mins",
                          style: TextStyle(fontSize: 12, color: Colors.grey[500]),
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                Row(
                  children: [
                    _orderStep(BaseLanguage.of(context).lblConfirmed, true, true),
                    _orderStep(BaseLanguage.of(context).lblPreparing, true, false),
                    _orderStep(BaseLanguage.of(context).lblReady, false, false),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _orderStep(String label, bool active, bool isFirst) {
    return Expanded(
      child: Column(
        children: [
          Row(
            children: [
              Expanded(child: Container(height: 2, color: isFirst ? Colors.transparent : (active ? primaryColor : const Color(0xFFF3F4F6)))),
              Container(
                height: 24,
                width: 24,
                decoration: BoxDecoration(
                  color: active ? primaryColor : const Color(0xFFF3F4F6),
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: Icon(
                    active ? Icons.check : Icons.local_dining_outlined,
                    size: 14,
                    color: active ? Colors.white : Colors.grey[400],
                  ),
                ),
              ),
              Expanded(child: Container(height: 2, color: (active ? primaryColor : const Color(0xFFF3F4F6)))),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            label,
            style: TextStyle(
              fontSize: 8,
              fontWeight: FontWeight.bold,
              color: active ? Colors.black87 : Colors.grey[400],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLoyaltyCard(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0),
      child: Container(
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: primaryColor.withOpacity(0.85),
          borderRadius: BorderRadius.circular(24),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  BaseLanguage.of(context).lblLoyaltyBalance,
                  style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: Colors.white70),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    BaseLanguage.of(context).lblGoldMember,
                    style: const TextStyle(fontSize: 9, fontWeight: FontWeight.bold, color: Colors.white),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              crossAxisAlignment: CrossAxisAlignment.baseline,
              textBaseline: TextBaseline.alphabetic,
              children: [
                const Text(
                  "4,520",
                  style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.white),
                ),
                const SizedBox(width: 4),
                Text(
                  BaseLanguage.of(context).lblPts,
                  style: const TextStyle(fontSize: 14, color: Colors.white70),
                ),
              ],
            ),
            const SizedBox(height: 16),
            ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: LinearProgressIndicator(
                value: 0.7,
                backgroundColor: Colors.white.withOpacity(0.2),
                valueColor: const AlwaysStoppedAnimation<Color>(Colors.white),
                minHeight: 6,
              ),
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "480 ${BaseLanguage.of(context).lblPtsToPlatinum}",
                  style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Colors.white70),
                ),
                Text(
                  BaseLanguage.of(context).lblViewRewards,
                  style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Colors.white),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildUpcomingReservations(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                BaseLanguage.of(context).lblUpcomingReservations,
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              Text(
                BaseLanguage.of(context).lblViewAll,
                style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.grey[400]),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        SizedBox(
          height: 140,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: 2,
            itemBuilder: (context, index) {
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                child: Container(
                  width: 260,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: const Color(0xFFF3F4F6)),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(
                              color: const Color(0xFFFFF7ED),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text(
                              BaseLanguage.of(context).lblTonight,
                              style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: primaryColor),
                            ),
                          ),
                          const Icon(Icons.more_horiz, color: Colors.grey, size: 16),
                        ],
                      ),
                      const SizedBox(height: 12),
                      const Text(
                        "Aura Fine Dining",
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          _resvInfo(Icons.calendar_today_outlined, "Oct 24th"),
                          const SizedBox(width: 16),
                          _resvInfo(Icons.access_time, "8:00 PM"),
                          const SizedBox(width: 16),
                          _resvInfo(Icons.people_outline, "2 ${BaseLanguage.of(context).lblGuests}"),
                        ],
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _resvInfo(IconData icon, String label) {
    return Row(
      children: [
        Icon(icon, size: 12, color: primaryColor),
        const SizedBox(width: 4),
        Text(label, style: TextStyle(fontSize: 10, color: Colors.grey[600])),
      ],
    );
  }

  Widget _buildBookNow(BuildContext context, Restaurant restaurant) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                BaseLanguage.of(context).lblBookNow,
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              GestureDetector(
                onTap: () => Get.to(() => TableBookingScreen(restaurant: restaurant)),
                child: Text(
                  BaseLanguage.of(context).lblNewBooking,
                  style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: primaryColor),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              _bookCard("assets/images/walkthrough1.png", "MAIN HALL", "Window Seat #14", () => Get.to(() => TableBookingScreen(restaurant: restaurant))),
              const SizedBox(width: 16),
              _bookCard("assets/images/walkthrough2.png", "OUTDOOR", "Private Booth A2", () => Get.to(() => TableBookingScreen(restaurant: restaurant))),
            ],
          ),
        ],
      ),
    );
  }

  Widget _bookCard(String image, String tag, String title, VoidCallback onTap) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          height: 200,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            image: DecorationImage(image: AssetImage(image), fit: BoxFit.cover),
          ),
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              gradient: LinearGradient(
                begin: Alignment.bottomCenter,
                end: Alignment.topCenter,
                colors: [
                  Colors.black.withOpacity(0.8),
                  Colors.transparent,
                ],
              ),
            ),
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Text(
                  tag,
                  style: TextStyle(
                    fontSize: 9,
                    fontWeight: FontWeight.bold,
                    color: primaryColor.withOpacity(0.9),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildBottomNavBar(BuildContext context, DashboardController controller) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 32),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 20,
            offset: const Offset(0, -5),
          ),
        ],
      ),
      child: Obx(() => Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _navItem(0, BaseLanguage.of(context).lblHome, Icons.home_outlined, Icons.home, controller),
          _navItem(1, "Booking", Icons.calendar_month_outlined, Icons.calendar_month, controller),
          _navItem(2, BaseLanguage.of(context).lblMenu, Icons.restaurant_menu_outlined, Icons.restaurant_menu, controller),
          _navItem(3, BaseLanguage.of(context).lblProfile, Icons.person_outline, Icons.person, controller),
        ],
      )),
    );
  }

  Widget _navItem(int index, String label, IconData icon, IconData activeIcon, DashboardController controller) {
    bool isActive = controller.activeIndex.value == index;
    return GestureDetector(
      onTap: () => controller.changeTab(index),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(isActive ? activeIcon : icon, color: isActive ? primaryColor : Colors.grey[400], size: 24),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: 9,
              fontWeight: FontWeight.bold,
              color: isActive ? primaryColor : Colors.grey[400],
            ),
          ),
        ],
      ),
    );
  }
}
