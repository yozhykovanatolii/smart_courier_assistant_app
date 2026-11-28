import 'package:flutter/material.dart';

class EmptiesCounterSection extends StatelessWidget {
  const EmptiesCounterSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          'Collected empties',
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
    return Text(
      '2',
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
    return FloatingActionButton.small(
      onPressed: () {},
      backgroundColor: Colors.white,
      foregroundColor: Colors.black,
      child: Icon(isIncreasing ? Icons.add : Icons.remove),
    );
  }
}
