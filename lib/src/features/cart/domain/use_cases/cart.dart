import 'package:cifarx_task/src/core/network/dio/api_client.dart';
import 'package:cifarx_task/src/features/cart/data/models/cart.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter/material.dart';

import '../repositories/cart.dart';

class CartUseCase {
  final CartRepository _repository;

  CartUseCase(this._repository);

  Future<Either<ApiResponse<dynamic>, CartResponseModel>> call(int skip, int limit) async {
    return await _repository.fetchData(skip, limit);
  }
}
