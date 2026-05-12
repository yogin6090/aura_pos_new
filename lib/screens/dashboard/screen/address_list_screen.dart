import 'package:aura_pos/components/aura_app_bar.dart';
import 'package:aura_pos/screens/dashboard/controller/address_controller.dart';
import 'package:aura_pos/screens/dashboard/model/address_model.dart';
import 'package:aura_pos/screens/dashboard/screen/add_edit_address_screen.dart';
import 'package:aura_pos/screens/dashboard/screen/delete_address_bottom_sheet.dart';
import 'package:aura_pos/utils/colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class AddressListScreen extends GetView<AddressController> {
  const AddressListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(AddressController());
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: const AuraAppBar(title: "My Addresses"),
      body: Stack(
        children: [
          Obx(() => ListView.builder(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 100),
                itemCount: controller.addresses.length,
                itemBuilder: (context, index) {
                  return _buildAddressCard(context, controller.addresses[index], controller);
                },
              )),
          Positioned(
            bottom: 24,
            left: 20,
            right: 20,
            child: ElevatedButton(
              onPressed: () => Get.to(() => const AddEditAddressScreen()),
              style: ElevatedButton.styleFrom(
                backgroundColor: primaryColor,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                elevation: 4,
                shadowColor: primaryColor.withOpacity(0.4),
              ),
              child: const Text("Add New Address", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAddressCard(BuildContext context, AddressModel address, AddressController controller) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: const Color(0xFFF1F5F9)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.02),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(_getIconForType(address.type), color: primaryColor, size: 18),
                          const SizedBox(width: 8),
                          Text(
                            address.title,
                            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: primaryColor, letterSpacing: 1),
                          ),
                          if (address.isDefault) ...[
                            const SizedBox(width: 12),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                              decoration: BoxDecoration(
                                color: primaryColor.withOpacity(0.1),
                                borderRadius: BorderRadius.circular(4),
                              ),
                              child: const Text(
                                "DEFAULT",
                                style: TextStyle(color: primaryColor, fontSize: 8, fontWeight: FontWeight.bold),
                              ),
                            ),
                          ],
                        ],
                      ),
                      const SizedBox(height: 12),
                      Text(
                        "${address.houseNo}, ${address.buildingName}${address.landmark.isNotEmpty ? ", ${address.landmark}" : ""}, ${address.street}",
                        style: TextStyle(color: Colors.grey[600], fontSize: 14, height: 1.4),
                      ),
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          _actionButton(Icons.edit_outlined, "Edit", () => Get.to(() => AddEditAddressScreen(address: address))),
                          const SizedBox(width: 16),
                          _actionButton(Icons.delete_outline, "Delete", () {
                            Get.bottomSheet(
                              DeleteAddressBottomSheet(onConfirm: () => controller.deleteAddress(address.id)),
                            );
                          }),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 16),
                SizedBox(
                  height: 80,
                  width: 80,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(16),
                    child: GoogleMap(
                      initialCameraPosition: CameraPosition(
                        target: LatLng(address.latitude, address.longitude),
                        zoom: 14,
                      ),
                      markers: {
                        Marker(
                          markerId: MarkerId(address.id.toString()),
                          position: LatLng(address.latitude, address.longitude),
                        ),
                      },
                      liteModeEnabled: false,
                      zoomControlsEnabled: false,
                      mapToolbarEnabled: false,
                      myLocationButtonEnabled: false,
                      scrollGesturesEnabled: false,
                      zoomGesturesEnabled: false,
                      tiltGesturesEnabled: false,
                      rotateGesturesEnabled: false,
                    ),
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            decoration: const BoxDecoration(
              color: Color(0xFFFFF7F2),
              borderRadius: BorderRadius.only(bottomLeft: Radius.circular(24), bottomRight: Radius.circular(24)),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Set as primary delivery location",
                  style: TextStyle(color: Colors.grey[500], fontSize: 12, fontWeight: FontWeight.w500),
                ),
                Transform.scale(
                  scale: 0.8,
                  child: Switch(
                    value: address.isDefault,
                    onChanged: (val) => controller.toggleDefault(address.id, val),
                    activeColor: Colors.white,
                    activeTrackColor: primaryColor,
                    inactiveThumbColor: Colors.white,
                    inactiveTrackColor: Colors.grey[200],
                    trackOutlineColor: WidgetStateProperty.all(Colors.transparent),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  IconData _getIconForType(AddressType type) {
    switch (type) {
      case AddressType.home:
        return Icons.home_outlined;
      case AddressType.work:
        return Icons.work_outline;
      case AddressType.other:
        return Icons.favorite_border;
    }
  }

  Widget _actionButton(IconData icon, String label, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Row(
        children: [
          Icon(icon, color: primaryColor, size: 16),
          const SizedBox(width: 4),
          Text(label, style: const TextStyle(color: primaryColor, fontSize: 13, fontWeight: FontWeight.w500)),
        ],
      ),
    );
  }
}
