import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:smart_courier_assistant_app/feature/proof_delivery/cubit/proof_delivery_cubit.dart';
import 'package:smart_courier_assistant_app/feature/proof_delivery/cubit/proof_delivery_state.dart';
import 'package:smart_courier_assistant_app/localization/generated/l10n.dart';
import 'package:smart_courier_assistant_app/ui/theme/app_colors.dart';

class DeliveryResultListView extends StatelessWidget {
  static const List<DeliveryResult> _deliveryResultOptions =
      DeliveryResult.values;

  const DeliveryResultListView({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 47,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: _deliveryResultOptions
            .map(
              (deliveryResult) => _DeliveryResultChip(deliveryResult),
            )
            .toList(),
      ),
    );
  }
}

class _DeliveryResultChip extends StatelessWidget {
  final DeliveryResult deliveryResult;

  const _DeliveryResultChip(this.deliveryResult);

  @override
  Widget build(BuildContext context) {
    final deliveryResultText = _mapDeliveryResultToString(
      context,
      deliveryResult,
    );
    final deliveryResultColor = _mapDeliveryResultToColor(
      context,
      deliveryResult,
    );
    final isDeliveryResultSelected = context.select<ProofDeliveryCubit, bool>(
      (filterCubit) => filterCubit.state.deliveryResult == deliveryResult,
    );
    return GestureDetector(
      onTap: () {
        context.read<ProofDeliveryCubit>().changeDeliveryResult(deliveryResult);
      },
      child: Container(
        width: 90,
        height: 47,
        padding: const EdgeInsets.symmetric(vertical: 3),
        decoration: BoxDecoration(
          color: isDeliveryResultSelected
              ? deliveryResultColor
              : AppColors.grey200,
          borderRadius: BorderRadius.circular(15),
        ),
        child: Center(
          child: Text(
            deliveryResultText,
            style: TextStyle(
              fontSize: MediaQuery.textScalerOf(context).scale(17),
              color: isDeliveryResultSelected ? Colors.white : AppColors.grey,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ),
    );
  }

  String _mapDeliveryResultToString(
    BuildContext context,
    DeliveryResult deliveryResult,
  ) {
    final l10n = S.of(context);
    switch (deliveryResult) {
      case DeliveryResult.handed:
        return l10n.handed;
      case DeliveryResult.atDoor:
        return l10n.atDoor;
      case DeliveryResult.failed:
        return l10n.failed;
    }
  }

  Color _mapDeliveryResultToColor(
    BuildContext context,
    DeliveryResult deliveryResult,
  ) {
    switch (deliveryResult) {
      case DeliveryResult.handed:
        return AppColors.green;
      case DeliveryResult.atDoor:
        return AppColors.yellow;
      case DeliveryResult.failed:
        return AppColors.red;
    }
  }
}
