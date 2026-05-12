enum RedemptionMethod { bill, vouchers, gift }

class VoucherModel {
  final int id;
  final String title;
  final String imageUrl;
  final int pointsCost;
  final String condition;

  VoucherModel({
    required this.id,
    required this.title,
    required this.imageUrl,
    required this.pointsCost,
    required this.condition,
  });
}
