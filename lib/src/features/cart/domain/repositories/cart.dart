import 'package:cifarx_task/src/core/network/dio/api_client.dart';
import 'package:cifarx_task/src/features/cart/data/models/cart.dart';
import 'package:dartz/dartz.dart';

abstract class CartRepository {
 Future<Either<ApiResponse<dynamic>, CartResponseModel>> fetchData(int skip, int limit);
}
