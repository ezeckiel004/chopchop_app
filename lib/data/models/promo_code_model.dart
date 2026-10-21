class PromoCodeModel {
  final String code;
  final double discountPercent; // e.g. 15 for 15%
  final double maxDiscount;
  final String description;

  const PromoCodeModel({
    required this.code,
    required this.discountPercent,
    this.maxDiscount = 5000.0,
    required this.description,
  });
}
