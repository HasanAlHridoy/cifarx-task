import 'package:cifarx_task/src/core/utils/extensions/context.dart';
import 'package:cifarx_task/src/core/utils/extensions/gap.dart';
import 'package:cifarx_task/src/features/cart/data/models/cart.dart';
import 'package:cifarx_task/src/features/cart/presentation/views/components/cart_modal.dart';
import 'package:cifarx_task/src/features/cart/presentation/views/components/price_and_discount.dart';
import 'package:cifarx_task/src/features/cart/presentation/views/components/product_item.dart';
import 'package:cifarx_task/src/features/cart/presentation/views/components/stats_row.dart';
import 'package:flutter/material.dart';

class CartCard extends StatelessWidget {
  final Cart cart;
  const CartCard({super.key, required this.cart});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      elevation: 2,
      margin: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: InkWell(
        key: Key('my-cart'),
        borderRadius: BorderRadius.circular(12),
        onTap: () {
          showModalBottomSheet(
            context: context,
            useSafeArea: true,
            isScrollControlled: true,
            builder: (_) => CartModal(cart: cart),
          );
        },
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header Row
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Cart #${cart.id}', style: context.text.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(color: Colors.blue[50], borderRadius: BorderRadius.circular(12)),
                    child: Text('User ${cart.userId}', style: const TextStyle(fontSize: 12, color: Colors.blue)),
                  ),
                ],
              ),
              10.ph,
              // Price + Discount Row
              PriceAndDiscountRow(cart: cart),
              12.ph,
              // Stats Row
              StatsRow(cart: cart),
              10.ph,
              // Product Preview (first 2)
              const Divider(),
              ...cart.products.take(2).map((product) => ProductItem(product: product)),
              if (cart.products.length > 2)
                Text('+ ${cart.products.length - 2} more products...', style: const TextStyle(color: Colors.grey)),
            ],
          ),
        ),
      ),
    );
  }
}
