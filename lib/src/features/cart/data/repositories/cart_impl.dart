import 'dart:developer';
import 'dart:io';

import 'package:cifarx_task/src/core/network/api_client.export.dart';
import 'package:cifarx_task/src/core/network/dio/api_client.dart';
import 'package:cifarx_task/src/features/cart/data/models/cart.dart';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';

import '../../domain/repositories/cart.dart';

class CartRepositoryImpl implements CartRepository {
  final ApiClient apiClient;

  CartRepositoryImpl(this.apiClient);

  @override
  Future<Either<ApiResponse<dynamic>, CartResponseModel>> fetchData(int skip, int limit) async {
    try {
      final response = await apiClient.get(path: ApiEndpoints.myCart, query: {'skip': skip, 'limit': limit});

      final data = response.data;
      log('Response data type: ${data.runtimeType}');

      if (data is Map<String, dynamic>) {
        return Right(CartResponseModel.fromJson(data));
      } else {
        return Left(
          ApiResponse.failure(
            DioException(
              requestOptions: RequestOptions(path: ApiEndpoints.myCart),
              error: 'Invalid response data',
            ),
          ),
        );
      }
    } on SocketException catch (e) {
      log('No internet connection. $e');
      return Left(
        ApiResponse.failure(
          DioException(
            requestOptions: RequestOptions(path: ApiEndpoints.myCart),
            error: 'No internet connection',
          ),
        ),
      );
    } catch (e) {
      log('Cart error: $e');
      return Left(
        ApiResponse.failure(
          DioException(
            requestOptions: RequestOptions(path: ApiEndpoints.myCart),
            error: 'Cart error',
          ),
        ),
      );
    }
  }
}
