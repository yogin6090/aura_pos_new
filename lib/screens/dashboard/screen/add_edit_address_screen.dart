import 'package:aura_pos/components/aura_app_bar.dart';
import 'package:aura_pos/screens/dashboard/controller/address_controller.dart';
import 'package:aura_pos/screens/dashboard/model/address_model.dart';
import 'package:aura_pos/utils/colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class AddEditAddressScreen extends StatefulWidget {
  final AddressModel? address;

  const AddEditAddressScreen({super.key, this.address});

  @override
  State<AddEditAddressScreen> createState() => _AddEditAddressScreenState();
}

class _AddEditAddressScreenState extends State<AddEditAddressScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _houseController;
  late TextEditingController _buildingController;
  late TextEditingController _streetController;
  late TextEditingController _landmarkController;
  late AddressType _selectedType;  
  
  LatLng _currentLocation = const LatLng(40.7484, -73.9857); // Default NY
  GoogleMapController? _mapController;

  @override
  void initState() {
    super.initState();
    _houseController = TextEditingController(text: widget.address?.houseNo ?? "");
    _buildingController = TextEditingController(text: widget.address?.buildingName ?? "");
    _streetController = TextEditingController(text: widget.address?.street ?? "");
    _landmarkController = TextEditingController(text: widget.address?.landmark ?? "");
    _selectedType = widget.address?.type ?? AddressType.home;
    
    if (widget.address != null) {
      _currentLocation = LatLng(widget.address!.latitude, widget.address!.longitude);
    } else {
      _getUserLocation();
    }
  }

  Future<void> _getUserLocation() async {
    final controller = Get.find<AddressController>();
    final pos = await controller.getCurrentPosition();
    if (pos != null) {
      setState(() {
        _currentLocation = LatLng(pos.latitude, pos.longitude);
      });
      _mapController?.animateCamera(CameraUpdate.newLatLng(_currentLocation));
    }
  }

  @override
  void dispose() {
    _houseController.dispose();
    _buildingController.dispose();
    _streetController.dispose();
    _landmarkController.dispose();
    _mapController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isEdit = widget.address != null;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AuraAppBar(title: isEdit ? "Edit Address" : "Add New Address"),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Stack(
              children: [
                SizedBox(
                  height: 300,
                  width: double.infinity,
                  child: GoogleMap(
                    initialCameraPosition: CameraPosition(target: _currentLocation, zoom: 15),
                    onMapCreated: (controller) => _mapController = controller,
                    onCameraMove: (position) {
                      setState(() {
                         _currentLocation = position.target;
                      });
                    },
                    markers: {
                      Marker(
                        markerId: const MarkerId("selected_pos"),
                        position: _currentLocation,
                      ),
                    },
                    myLocationEnabled: true,
                    myLocationButtonEnabled: false,
                    zoomControlsEnabled: false,
                  ),
                ),
                Positioned(
                  bottom: 16,
                  left: 0,
                  right: 0,
                  child: Center(
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 10)],
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(isEdit ? Icons.touch_app_outlined : Icons.gps_fixed, color: primaryColor, size: 16),
                          const SizedBox(width: 8),
                          Text(
                            isEdit ? "HOLD AND DRAG PIN TO ADJUST" : "PRECISE LOCATION ACTIVE",
                            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 10, color: Color(0xFF1E293B)),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.all(24),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Address Details",
                      style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Color(0xFF1E293B)),
                    ),
                    const SizedBox(height: 24),
                    _buildField("HOUSE / FLAT NO.", "e.g. 402, Block B", _houseController),
                    const SizedBox(height: 20),
                    _buildField("APARTMENT / BUILDING NAME", "e.g. Skyline Residency", _buildingController),
                    const SizedBox(height: 20),
                    _buildField("STREET / AREA", "e.g. Park Avenue South", _streetController),
                    const SizedBox(height: 20),
                    _buildField("LANDMARK (OPTIONAL)", "e.g. Near Central Park West", _landmarkController),
                    const SizedBox(height: 32),
                    const Text(
                      "SAVE AS",
                      style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Color(0xFF94A3B8), letterSpacing: 1),
                    ),
                    const SizedBox(height: 12),
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      padding: const EdgeInsets.symmetric(vertical: 4),
                      child: Row(
                        children: [
                          _typeChip(AddressType.home, Icons.home_outlined, "Home"),
                          const SizedBox(width: 12),
                          _typeChip(AddressType.work, Icons.work_outline, "Work"),
                          const SizedBox(width: 12),
                          _typeChip(AddressType.other, Icons.more_horiz, "Other"),
                        ],
                      ),
                    ),
                    const SizedBox(height: 48),
                    ElevatedButton(
                      onPressed: _saveAddress,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: primaryColor,
                        foregroundColor: Colors.white,
                        minimumSize: const Size(double.infinity, 56),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                        elevation: 0,
                      ),
                      child: Text(
                        isEdit ? "Save Changes" : "Save Address >",
                        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildField(String label, String hint, TextEditingController controller) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: primaryColor, letterSpacing: 0.5),
        ),
        TextFormField(
          controller: controller,
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: TextStyle(color: Colors.grey[300], fontSize: 16),
            enabledBorder: const UnderlineInputBorder(borderSide: BorderSide(color: Color(0xFFE2E8F0))),
            focusedBorder: const UnderlineInputBorder(borderSide: BorderSide(color: primaryColor)),
            contentPadding: const EdgeInsets.symmetric(vertical: 8),
          ),
          validator: (val) => val == null || val.isEmpty ? "Field required" : null,
        ),
      ],
    );
  }

  Widget _typeChip(AddressType type, IconData icon, String label) {
    bool isSelected = _selectedType == type;
    return GestureDetector(
      onTap: () => setState(() => _selectedType = type),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        decoration: BoxDecoration(
          color: isSelected ? primaryColor : Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: isSelected ? primaryColor : const Color(0xFFE2E8F0)),
        ),
        child: Row(
          children: [
            Icon(icon, color: isSelected ? Colors.white : Colors.black87, size: 18),
            const SizedBox(width: 8),
            Text(
              label,
              style: TextStyle(
                color: isSelected ? Colors.white : Colors.black87,
                fontSize: 13,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _saveAddress() {
    if (_formKey.currentState!.validate()) {
      final controller = Get.find<AddressController>();
      final newAddress = AddressModel(
        id: widget.address?.id ?? DateTime.now().millisecondsSinceEpoch,
        title: _selectedType.name.toUpperCase(),
        houseNo: _houseController.text,
        buildingName: _buildingController.text,
        street: _streetController.text,
        landmark: _landmarkController.text,
        latitude: _currentLocation.latitude,
        longitude: _currentLocation.longitude,
        type: _selectedType,
        isDefault: widget.address?.isDefault ?? false,
      );

      if (widget.address != null) {
        controller.updateAddress(newAddress);
      } else {
        controller.addAddress(newAddress);
      }
      Get.back();
    }
  }
}
