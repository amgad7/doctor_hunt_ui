class FeatureDoctor {
  final String image;
  final String name;
  final String price;
  final double rating;
  final bool isFavorite;

  FeatureDoctor({
    required this.image,
    required this.name,
    required this.price,
    required this.rating,
    this.isFavorite = false,
  });
}
