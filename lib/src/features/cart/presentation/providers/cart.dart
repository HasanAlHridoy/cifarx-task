import 'dart:async';
import 'dart:convert';
import 'dart:developer';

import 'package:cifarx_task/src/core/database/hive_service.dart';
import 'package:cifarx_task/src/core/network/dio/api_client.dart';
import 'package:cifarx_task/src/core/router/app_routers.dart';
import 'package:cifarx_task/src/core/shared/toast/toast.dart';
import 'package:cifarx_task/src/features/cart/data/models/cart.dart';
import 'package:cifarx_task/src/features/cart/domain/use_cases/cart.dart';
import 'package:cifarx_task/src/injector.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

typedef CartNotifier = AutoDisposeAsyncNotifierProviderFamily<CartProvider, void, BuildContext>;

final cartProvider = CartNotifier(CartProvider.new);

class CartProvider extends AutoDisposeFamilyAsyncNotifier<void, BuildContext> {
  CartResponseModel? cartData;
  List<Cart> carts = [];
  final _pageSize = 10;
  PagingController<int, Cart>? cartPagingController;

  @override
  FutureOr build(BuildContext arg) async {
    cartPagingController?.dispose();

    cartPagingController = PagingController<int, Cart>(
      getNextPageKey: (state) => state.lastPageIsEmpty ? null : state.nextIntPageKey,
      fetchPage: (pageKey) => fetchCarts(pageKey),
    );

    final isOnline = await isConnected;
    if (isOnline) {
      carts.clear();
      Timer.periodic(Duration(minutes: 2), (timer) {
        refresh();
      });
    }
  }

  // Check internet connectivity
  Future<bool> get isConnected async {
    final connectivity = await (Connectivity().checkConnectivity());
    log('Connectivity: $connectivity');
    if (connectivity.contains(ConnectivityResult.ethernet) ||
        connectivity.contains(ConnectivityResult.wifi) ||
        connectivity.contains(ConnectivityResult.mobile)) {
      return true;
    }
    return false;
  }

  // Fetch carts with pagination
  Future<List<Cart>> fetchCarts(int pageKey) async {
    try {
      if (pageKey == 1) {
        EasyLoading.show();
      }

      final isOnline = await isConnected;

      if (!isOnline) {
        final cacheService = ref.read(cacheServiceProvider);
        final List<dynamic> cachedData = jsonDecode(await cacheService.getCart ?? '');
        final List<Cart> cachedCarts = cachedData.map((e) => Cart.fromJson(e)).toList();

        log('Retrieved carts from cache: $cachedCarts');

        ref.notifyListeners();
        if (pageKey == 1) {
          return cachedCarts;
        }
        return [];
      } else {
        final skip = (pageKey - 1) * _pageSize;
        final response = await sl<CartUseCase>().call(skip, _pageSize);

        response.fold(
          (error) {
            if (error.statusCode == 403) {
              if (arg.mounted) {
                FlashCard.showError(errorMessage: 'Session expired. Please log in again.');
                arg.go(AppRoutes.login);
              }
            }
          },
          (success) {
            log('CartProvider fetched cartResponse: ${success.carts}');
            cartData = success;
            log('Total carts fetched: ${cartData!.carts.length}');
            ref.notifyListeners();
          },
        );

        final cacheService = ref.read(cacheServiceProvider);

        carts.addAll(cartData!.carts);

        await cacheService.setCart(jsonEncode(carts.map((e) => e.toJson()).toList()));
        EasyLoading.dismiss();
        ref.notifyListeners();
        log('Cached Data: $carts');
        return cartData!.carts;
      }
    } catch (e) {
      EasyLoading.dismiss();
      FlashCard.showError(errorMessage: 'Failed to load cart data. Please try again.');
      rethrow;
    } finally {
      EasyLoading.dismiss();
      ref.notifyListeners();
    }
  }

  Future<void> refresh() async {
    cartPagingController?.refresh();
  }
}
