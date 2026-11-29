import 'package:smart_courier_assistant_app/data/models/api/proof_delivery_info_model.dart';

class OrderInfoModel {
  final int id;
  final String clientFullName;
  final String clientPhoneNumber;
  final String address;
  final double latitude;
  final double longitude;
  final int bottleQuantity;
  final DateTime plannedEta;
  final DateTime deliveryBy;
  final String deliveryRisk;
  final String status;
  final int orderIndex;
  final ProofDeliveryInfoModel? proofDeliveryInfoModel;

  OrderInfoModel({
    required this.id,
    required this.clientFullName,
    required this.clientPhoneNumber,
    required this.address,
    required this.latitude,
    required this.longitude,
    required this.bottleQuantity,
    required this.plannedEta,
    required this.deliveryBy,
    required this.deliveryRisk,
    required this.status,
    required this.orderIndex,
    this.proofDeliveryInfoModel,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'client_full_name': clientFullName,
      'client_phone_number': clientPhoneNumber,
      'address': address,
      'latitude': latitude,
      'longitude': longitude,
      'bottle_quantity': bottleQuantity,
      'planned_eta': plannedEta.millisecondsSinceEpoch,
      'delivery_by': deliveryBy.millisecondsSinceEpoch,
      'delivery_risk': deliveryRisk,
      'status': status,
      'order_index': orderIndex,
    };
  }

  factory OrderInfoModel.fromJson(Map<String, dynamic> json) {
    return OrderInfoModel(
      id: json['id'] as int,
      clientFullName: json['client_full_name'] as String,
      clientPhoneNumber: json['client_phone_number'] as String,
      address: json['address'] as String,
      latitude: json['latitude'] as double,
      longitude: json['longitude'] as double,
      bottleQuantity: json['bottle_quantity'] as int,
      plannedEta: DateTime.parse(json['planned_eta'] as String),
      deliveryBy: DateTime.parse(json['delivery_by'] as String),
      deliveryRisk: json['delivery_risk'] as String,
      status: json['status'] as String,
      orderIndex: json['order_index'] as int,
      proofDeliveryInfoModel: json['proof_delivery'] != null
          ? ProofDeliveryInfoModel.fromJson(json['proof_delivery'])
          : null,
    );
  }
}
