import 'package:get/get.dart';
import 'package:geolocator/geolocator.dart';
import '../model/address_model.dart';

class AddressController extends GetxController {
  var addresses = <AddressModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    // Load mockup data with actual coordinates (New York area)
    addresses.addAll([
      AddressModel(
        id: 1,
        title: "HOME",
        houseNo: "123 Elegant Suites",
        buildingName: "Downtown Penthouse",
        street: "New York, NY 10001",
        landmark: "",
        latitude: 40.7484,
        longitude: -73.9857,
        type: AddressType.home,
        isDefault: true,
      ),
      AddressModel(
        id: 2,
        title: "WORK",
        houseNo: "Aura HQ, Floor 42",
        buildingName: "Business Bay Tower",
        street: "New York, NY 10013",
        landmark: "",
        latitude: 40.7128,
        longitude: -74.0060,
        type: AddressType.work,
        isDefault: false,
      ),
      AddressModel(
        id: 3,
        title: "PARENTS",
        houseNo: "The Gables",
        buildingName: "45 Heritage Lane",
        street: "Greenwich, CT 06830",
        landmark: "",
        latitude: 41.0262,
        longitude: -73.6282,
        type: AddressType.other,
        isDefault: false,
      ),
    ]);
  }

  Future<Position?> getCurrentPosition() async {
    bool serviceEnabled;
    LocationPermission permission;

    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) return null;

    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) return null;
    }
    
    if (permission == LocationPermission.deniedForever) return null;

    return await Geolocator.getCurrentPosition();
  }

  void addAddress(AddressModel address) {
    if (address.isDefault) {
      for (int i = 0; i < addresses.length; i++) {
        addresses[i] = _updateIsDefault(addresses[i], false);
      }
    }
    addresses.add(address);
  }

  void updateAddress(AddressModel updatedAddress) {
    int index = addresses.indexWhere((val) => val.id == updatedAddress.id);
    if (index != -1) {
      if (updatedAddress.isDefault) {
        for (int i = 0; i < addresses.length; i++) {
          addresses[i] = _updateIsDefault(addresses[i], false);
        }
      }
      addresses[index] = updatedAddress;
    }
  }

  void toggleDefault(int id, bool isDefault) {
    if (!isDefault) return; 
    for (int i = 0; i < addresses.length; i++) {
      if (addresses[i].id == id) {
        addresses[i] = _updateIsDefault(addresses[i], true);
      } else {
        addresses[i] = _updateIsDefault(addresses[i], false);
      }
    }
  }

  void deleteAddress(int id) {
    addresses.removeWhere((element) => element.id == id);
  }

  AddressModel _updateIsDefault(AddressModel original, bool isDefaultValue) {
    return AddressModel(
      id: original.id,
      title: original.title,
      houseNo: original.houseNo,
      buildingName: original.buildingName,
      street: original.street,
      landmark: original.landmark,
      latitude: original.latitude,
      longitude: original.longitude,
      type: original.type,
      isDefault: isDefaultValue,
    );
  }
}
