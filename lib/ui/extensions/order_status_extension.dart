import 'package:flutter/material.dart';
import 'package:smart_courier_assistant_app/domain/entity/order_entity.dart';
import 'package:smart_courier_assistant_app/localization/generated/l10n.dart';

extension OrderStatusExtension on OrderStatus {
  String mapOrderStatusToText(BuildContext context) {
    final l10n = S.of(context);
    switch (this) {
      case OrderStatus.active:
        return l10n.active;
      case OrderStatus.delivered:
        return l10n.delivered;
    }
  }
}
