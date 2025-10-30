import 'package:flutter/material.dart';
import '../../domain/repositories/login.dart';
import '../../data/sources/local/login.dart';
import '../../data/sources/remote/login.dart';

class LoginRepositoryImpl implements LoginRepository {
  final LoginLocalService _localService;
  final LoginRemoteService _remoteService;

  LoginRepositoryImpl(this._localService, this._remoteService);

  void show() {
    debugPrint('LoginLocalService: $_localService');
    debugPrint('LoginRemoteService: $_remoteService');
  }
}
