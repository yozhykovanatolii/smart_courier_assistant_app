import 'package:flutter/material.dart';
import 'package:smart_courier_assistant_app/ui/theme/app_colors.dart';

class DeliveryResultListView extends StatelessWidget {
  const DeliveryResultListView({super.key});

  @override
  Widget build(BuildContext context) {
    return const SizedBox(
      height: 47,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _DeliveryResultChip('Handed'),
          _DeliveryResultChip('At door'),
          _DeliveryResultChip('Failed'),
        ],
      ),
    );
  }
}

class _DeliveryResultChip extends StatelessWidget {
  final String deliveryResult;

  const _DeliveryResultChip(this.deliveryResult);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {},
      child: Container(
        width: 90,
        height: 47,
        padding: const EdgeInsets.symmetric(vertical: 3),
        decoration: BoxDecoration(
          color: AppColors.blue600,
          borderRadius: BorderRadius.circular(15),
        ),
        child: Center(
          child: Text(
            deliveryResult,
            style: TextStyle(
              fontSize: MediaQuery.textScalerOf(context).scale(17),
              color: Colors.white,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ),
    );
  }
}
