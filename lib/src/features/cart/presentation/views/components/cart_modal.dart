import 'package:cifarx_task/src/core/utils/extensions/context.dart';
import 'package:cifarx_task/src/features/cart/data/models/cart.dart';
import 'package:flutter/material.dart';

class CartModal extends StatelessWidget {
  const CartModal({super.key, required this.cart});

  final Cart cart;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom, left: 16, right: 16, top: 20),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Cart Details #${cart.id}',
              style: context.text.titleLarge?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 6),
            Text('User ID: ${cart.userId}', style: const TextStyle(color: Colors.grey)),
            const SizedBox(height: 8),
            Divider(thickness: 1, color: Colors.grey[300]),
            const SizedBox(height: 8),
            Text('Total Products: ${cart.totalProducts}'),
            Text('Total Quantity: ${cart.totalQuantity}'),
            Text('Total Price: ৳${cart.total.toStringAsFixed(2)}', style: const TextStyle(fontWeight: FontWeight.bold)),
            Text(
              'Discounted Total: ৳${cart.discountedTotal.toStringAsFixed(2)}',
              style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.green),
            ),
            Text(
              'You Saved ৳${(cart.total - cart.discountedTotal).toStringAsFixed(2)}',
              style: const TextStyle(color: Colors.teal, fontWeight: FontWeight.w500),
            ),
            const SizedBox(height: 10),
            Divider(thickness: 1, color: Colors.grey[300]),
            const SizedBox(height: 10),
            Text('Products', style: context.text.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            ...cart.products.map(
              (product) => Card(
                elevation: 1,
                margin: const EdgeInsets.symmetric(vertical: 6),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                child: ListTile(
                  leading: ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Image.network(
                      product.thumbnail,
                      width: 50,
                      height: 50,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => const Icon(Icons.image_not_supported),
                    ),
                  ),
                  title: Text(product.title, style: const TextStyle(fontWeight: FontWeight.w600)),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('৳${product.price.toStringAsFixed(2)} × ${product.quantity}'),
                      Text(
                        'Discount: ${product.discountPercentage.toStringAsFixed(1)}%',
                        style: const TextStyle(color: Colors.teal, fontSize: 12),
                      ),
                    ],
                  ),
                  trailing: Text(
                    '৳${product.total.toStringAsFixed(2)}',
                    style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.black87),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
