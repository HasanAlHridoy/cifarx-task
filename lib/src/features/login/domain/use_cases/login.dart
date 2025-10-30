import 'package:flutter/material.dart';

import '../repositories/login.dart';

class LoginUseCase {
  final LoginRepository _repository;

  LoginUseCase(this._repository);

  void show() {
    debugPrint('LoginUseCase: $_repository');
  }
}
