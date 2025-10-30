import 'package:cifarx_task/src/features/cart/data/models/cart.dart';
import 'package:flutter/material.dart';

class PriceAndDiscountRow extends StatelessWidget {
  const PriceAndDiscountRow({super.key, required this.cart});

  final Cart cart;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '৳${cart.discountedTotal.toStringAsFixed(2)}',
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.green),
            ),
            if (cart.total != cart.discountedTotal)
              Text(
                '৳${cart.total.toStringAsFixed(2)}',
                style: const TextStyle(fontSize: 14, color: Colors.grey, decoration: TextDecoration.lineThrough),
              ),
          ],
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(color: Colors.green[50], borderRadius: BorderRadius.circular(16)),
          child: Text(
            'Save ৳${(cart.total - cart.discountedTotal).toStringAsFixed(2)}',
            style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: Colors.green),
          ),
        ),
      ],
    );
  }
}
