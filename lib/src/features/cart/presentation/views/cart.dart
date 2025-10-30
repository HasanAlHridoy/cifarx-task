import 'dart:developer';

import 'package:cifarx_task/src/core/shared/internet/provider/internet.dart';
import 'package:cifarx_task/src/features/cart/data/models/cart.dart';
import 'package:cifarx_task/src/features/cart/presentation/providers/cart.dart';
import 'package:cifarx_task/src/features/cart/presentation/views/components/cart_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

class CartView extends ConsumerWidget {
  const CartView({super.key});
  static const String name = 'cart-view';
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.watch(isConnectedPd);
    ref.watch(cartProvider(context));
    final notifier = ref.watch(cartProvider(context).notifier);
    final isConnected = ref.watch(isConnectedPd);

    log('Building CartView');
    return Scaffold(
      backgroundColor: Color(0xFFefeff3),
      appBar: AppBar(
        title: const Text('Cart'),
        actions: [
          isConnected
              ? IconButton(onPressed: () {}, icon: Icon(Icons.wifi_outlined))
              : IconButton(onPressed: () {}, icon: Icon(Icons.wifi_off_outlined)),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () => notifier.refresh(),
        color: Colors.white,
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: PagingListener(
            controller: notifier.cartPagingController!,
            builder: (context, state, fetchNextPage) => PagedListView<int, Cart>(
              state: state,
              fetchNextPage: fetchNextPage,
              builderDelegate: PagedChildBuilderDelegate<Cart>(
                newPageProgressIndicatorBuilder: (_) => const SizedBox.shrink(),
                firstPageProgressIndicatorBuilder: (_) => SizedBox.shrink(),
                animateTransitions: true,
                itemBuilder: (context, cart, index) {
                  return CartCard(cart: cart);
                },
                noItemsFoundIndicatorBuilder: (_) => const Center(child: Text('No carts found.')),
                firstPageErrorIndicatorBuilder: (_) => const Center(child: Text('Error loading carts.')),
                newPageErrorIndicatorBuilder: (_) => const Center(child: Text('Failed to load more carts.')),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
