import 'package:smart_courier_assistant_app/data/models/api/proof_delivery_info_model.dart';
import 'package:smart_courier_assistant_app/domain/entity/proof_delivery_entity.dart';

class ProofDeliveryInfoMapper {
  static ProofDeliveryEntity? toEntity(ProofDeliveryInfoModel? model) {
    if (model == null) return null;

    return ProofDeliveryEntity(
      id: model.id,
      orderPhotos: model.orderPhotosUrl,
      entiesCollected: model.entiesCollected,
      latitude: model.latitude,
      longitude: model.longitude,
      confirmedAt: model.confirmedAt,
      deliveryResult: _mapDeliveryResult(model.deliveryResult),
    );
  }

  static ProofDeliveryInfoModel? fromEntity(ProofDeliveryEntity? entity) {
    if (entity == null) return null;

    return ProofDeliveryInfoModel(
      id: entity.id,
      deliveryResult: entity.deliveryResult.text,
      entiesCollected: entity.entiesCollected,
      latitude: entity.latitude,
      longitude: entity.longitude,
      orderPhotosUrl: entity.orderPhotos,
      confirmedAt: entity.confirmedAt,
    );
  }

  static DeliveryResult _mapDeliveryResult(String deliveryResult) {
    return DeliveryResult.values.firstWhere(
      (result) => result.text == deliveryResult,
      orElse: () => DeliveryResult.handed,
    );
  }
}
