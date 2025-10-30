import 'package:get_it/get_it.dart';
import 'package:cifarx_task/src/core/network/api_client.export.dart';
import 'package:cifarx_task/src/core/network/dio/api_client.dart';
import 'package:cifarx_task/src/features/cart/data/repositories/cart_impl.dart';
import 'package:cifarx_task/src/features/cart/domain/repositories/cart.dart';
import 'package:cifarx_task/src/features/cart/domain/use_cases/cart.dart';

final GetIt sl = GetIt.instance;

Future<void> initializeServiceLocator() async {
  // Services
  sl.registerSingleton<ApiClient>(ApiClient(baseUrl: ApiEndpoints.baseUrl));

  // Repositories
  sl.registerSingleton<CartRepository>(
    CartRepositoryImpl(sl()), // Pass ApiClient if needed
  );

  // Use Cases
  sl.registerSingleton<CartUseCase>(
    CartUseCase(sl<CartRepository>()),
  );
}

