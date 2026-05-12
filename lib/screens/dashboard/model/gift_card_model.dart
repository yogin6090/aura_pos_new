class GiftCardDesign {
  final String title;
  final String image;
  final String description;

  GiftCardDesign({
    required this.title,
    required this.image,
    required this.description,
  });
}

class GiftCardModel {
  final GiftCardDesign design;
  final double amount;
  final String recipientName;
  final String recipientContact;
  final String personalMessage;
  final String code;
  final String expiryDate;
  final String type;

  GiftCardModel({
    required this.design,
    required this.amount,
    required this.recipientName,
    required this.recipientContact,
    required this.personalMessage,
    required this.code,
    required this.expiryDate,
    this.type = "Premium Dining",
  });
}
