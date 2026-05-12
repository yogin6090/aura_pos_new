enum AddressType { home, work, other }

class AddressModel {
  final int id;
  final String title;
  final String houseNo;
  final String buildingName;
  final String street;
  final String landmark;
  final double latitude;
  final double longitude;
  final AddressType type;
  final bool isDefault;

  AddressModel({
    required this.id,
    required this.title,
    required this.houseNo,
    required this.buildingName,
    required this.street,
    required this.landmark,
    required this.latitude,
    required this.longitude,
    required this.type,
    this.isDefault = false,
  });

  String get fullAddress => "$houseNo, $buildingName, $street${landmark.isNotEmpty ? ", $landmark" : ""}";
}
