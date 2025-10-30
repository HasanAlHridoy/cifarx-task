import 'package:cifarx_task/src/features/cart/data/models/cart.dart';
import 'package:flutter/material.dart';

class StatsRow extends StatelessWidget {
  const StatsRow({super.key, required this.cart});

  final Cart cart;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            const Icon(Icons.shopping_bag_outlined, size: 18, color: Colors.blueGrey),
            const SizedBox(width: 6),
            Text('${cart.totalProducts} products'),
          ],
        ),
        Row(
          children: [
            const Icon(Icons.format_list_numbered, size: 18, color: Colors.blueGrey),
            const SizedBox(width: 6),
            Text('${cart.totalQuantity} items'),
          ],
        ),
      ],
    );
  }
}
