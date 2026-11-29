class ProofDeliveryInfoModel {
  final int id;
  final String deliveryResult;
  final int entiesCollected;
  final double latitude;
  final double longitude;
  final List<String> orderPhotosUrl;
  final DateTime confirmedAt;

  ProofDeliveryInfoModel({
    required this.id,
    required this.entiesCollected,
    required this.orderPhotosUrl,
    required this.latitude,
    required this.longitude,
    required this.deliveryResult,
    required this.confirmedAt,
  });

  factory ProofDeliveryInfoModel.fromJson(Map<String, dynamic> json) {
    return ProofDeliveryInfoModel(
      id: json['id'] as int,
      deliveryResult: json['delivery_type'] as String,
      entiesCollected: json['empties_collected'] as int,
      latitude: json['latitude'] as double,
      longitude: json['longitude'] as double,
      orderPhotosUrl: List<String>.from(json['order_photos_url']),
      confirmedAt: DateTime.parse(json['confirmed_at'] as String),
    );
  }
}
