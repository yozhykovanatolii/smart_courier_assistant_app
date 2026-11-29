class OrderDeliveryProofRequest {
  final int entiesCollected;
  final List<String> orderPhotos;
  final double latitude;
  final double longitude;
  final String deliveryResult;

  OrderDeliveryProofRequest({
    required this.entiesCollected,
    required this.orderPhotos,
    required this.latitude,
    required this.longitude,
    required this.deliveryResult,
  });

  Map<String, dynamic> toJson() {
    return {
      'delivery_type': deliveryResult,
      'order_photos_url': orderPhotos,
      'empties_collected': entiesCollected,
      'latitude': latitude,
      'longitude': longitude,
    };
  }
}
