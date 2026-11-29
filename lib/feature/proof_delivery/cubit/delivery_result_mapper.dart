import 'package:smart_courier_assistant_app/feature/proof_delivery/cubit/proof_delivery_state.dart';

extension DeliveryResultMapper on DeliveryResult {
  String get deliveryResultText => switch (this) {
    DeliveryResult.handed => 'handed',
    DeliveryResult.atDoor => 'left_at_door',
    DeliveryResult.failed => 'failed',
  };
}
