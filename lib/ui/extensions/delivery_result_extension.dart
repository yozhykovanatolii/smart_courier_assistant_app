import 'package:flutter/material.dart';
import 'package:smart_courier_assistant_app/domain/entity/proof_delivery_entity.dart';
import 'package:smart_courier_assistant_app/localization/generated/l10n.dart';

extension DeliveryResultExtension on DeliveryResult {
  String mapDeliveryResultToText(BuildContext context) {
    final l10n = S.of(context);
    switch (this) {
      case DeliveryResult.handed:
        return l10n.handed;
      case DeliveryResult.atDoor:
        return l10n.atDoor;
      case DeliveryResult.failed:
        return l10n.failed;
    }
  }
}
