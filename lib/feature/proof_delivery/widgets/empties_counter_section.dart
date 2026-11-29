import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:smart_courier_assistant_app/feature/proof_delivery/cubit/proof_delivery_cubit.dart';
import 'package:smart_courier_assistant_app/localization/generated/l10n.dart';

class EmptiesCounterSection extends StatelessWidget {
  const EmptiesCounterSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          S.of(context).collectedEmpties,
          style: Theme.of(context).textTheme.labelLarge,
        ),
        const Row(
          mainAxisSize: MainAxisSize.min,
          spacing: 10,
          children: [
            _QuantityActionButton(
              isIncreasing: false,
            ),
            _CounterResultSection(),
            _QuantityActionButton(),
          ],
        ),
      ],
    );
  }
}

class _CounterResultSection extends StatelessWidget {
  const _CounterResultSection();

  @override
  Widget build(BuildContext context) {
    final emptiesCollected = context.select(
      (ProofDeliveryCubit proofDeliveryCubit) =>
          proofDeliveryCubit.state.emptiesCollected,
    );
    return Text(
      '$emptiesCollected',
      style: TextStyle(
        fontSize: MediaQuery.textScalerOf(context).scale(18),
        fontWeight: FontWeight.w500,
      ),
    );
  }
}

class _QuantityActionButton extends StatelessWidget {
  final bool isIncreasing;

  const _QuantityActionButton({
    this.isIncreasing = true,
  });

  @override
  Widget build(BuildContext context) {
    final proofDeliveryCubit = context.read<ProofDeliveryCubit>();
    return FloatingActionButton.small(
      onPressed: () {
        isIncreasing
            ? proofDeliveryCubit.increaseEmptiesCollected()
            : proofDeliveryCubit.decreaseEmptiesCollected();
      },
      backgroundColor: Colors.white,
      foregroundColor: Colors.black,
      child: Icon(isIncreasing ? Icons.add : Icons.remove),
    );
  }
}
