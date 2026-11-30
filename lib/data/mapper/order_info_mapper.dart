import 'package:smart_courier_assistant_app/data/mapper/proof_delivery_info_mapper.dart';
import 'package:smart_courier_assistant_app/data/models/api/order_info_model.dart';
import 'package:smart_courier_assistant_app/domain/entity/address_entity.dart';
import 'package:smart_courier_assistant_app/domain/entity/order_entity.dart';

class OrderInfoMapper {
  static OrderEntity toEntity(OrderInfoModel orderModel) {
    final proofDeliveryEntity = ProofDeliveryInfoMapper.toEntity(
      orderModel.proofDeliveryInfoModel,
    );

    return OrderEntity(
      id: orderModel.id.toString(),
      clientFullName: orderModel.clientFullName,
      clientPhoneNumber: orderModel.clientPhoneNumber,
      address: AddressEntity(
        name: orderModel.address,
        latitude: orderModel.latitude,
        longitude: orderModel.longitude,
      ),
      bottleQuantity: orderModel.bottleQuantity,
      plannedEta: orderModel.plannedEta,
      deliveryBy: orderModel.deliveryBy,
      deliveryRisk: _mapFromText(orderModel.deliveryRisk),
      proofDeliveryEntity: proofDeliveryEntity,
      status: _mapStatusFromText(orderModel.status),
      orderIndex: orderModel.orderIndex,
    );
  }

  static OrderInfoModel fromEntity(OrderEntity order) {
    final proofDeliveryModel = ProofDeliveryInfoMapper.fromEntity(
      order.proofDeliveryEntity,
    );

    return OrderInfoModel(
      id: int.parse(order.id),
      clientFullName: order.clientFullName,
      clientPhoneNumber: order.clientPhoneNumber,
      address: order.address.name,
      latitude: order.address.latitude,
      longitude: order.address.longitude,
      bottleQuantity: order.bottleQuantity,
      plannedEta: order.plannedEta,
      deliveryBy: order.deliveryBy,
      deliveryRisk: order.deliveryRisk.text,
      status: order.status.statusText,
      orderIndex: order.orderIndex,
      proofDeliveryInfoModel: proofDeliveryModel,
    );
  }

  static OrderStatus _mapStatusFromText(String textStatus) {
    return OrderStatus.values.firstWhere(
      (status) => status.statusText == textStatus,
      orElse: () => OrderStatus.active,
    );
  }

  static DeliveryRisk _mapFromText(String textRisk) {
    return DeliveryRisk.values.firstWhere(
      (status) => status.text == textRisk,
      orElse: () => DeliveryRisk.unknown,
    );
  }
}
