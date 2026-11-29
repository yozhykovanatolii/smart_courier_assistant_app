enum DeliveryResult {
  handed('handed'),
  onTime('left_at_door'),
  failed('failed');

  final String text;

  const DeliveryResult(this.text);
}

class ProofDeliveryEntity {
  final int id;
  final List<String> orderPhotos;
  final int entiesCollected;
  final double latitude;
  final double longitude;
  final DateTime confirmedAt;
  final DeliveryResult deliveryResult;

  ProofDeliveryEntity({
    required this.id,
    required this.orderPhotos,
    required this.entiesCollected,
    required this.latitude,
    required this.longitude,
    required this.confirmedAt,
    required this.deliveryResult,
  });

  factory ProofDeliveryEntity.initial() {
    return ProofDeliveryEntity(
      id: 1,
      entiesCollected: 2,
      latitude: 0,
      longitude: 0,
      orderPhotos: [],
      confirmedAt: DateTime.now(),
      deliveryResult: DeliveryResult.handed,
    );
  }

  ProofDeliveryEntity copyWith({
    int? id,
    int? entiesCollected,
    double? latitude,
    double? longitude,
    List<String>? orderPhotos,
    DateTime? confirmedAt,
    DeliveryResult? deliveryResult,
  }) {
    return ProofDeliveryEntity(
      id: id ?? this.id,
      entiesCollected: entiesCollected ?? this.entiesCollected,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      orderPhotos: orderPhotos ?? this.orderPhotos,
      confirmedAt: confirmedAt ?? this.confirmedAt,
      deliveryResult: deliveryResult ?? this.deliveryResult,
    );
  }
}
