import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

typedef LoginNotifier = NotifierProvider<LoginProvider, void>;

final loginProvider = LoginNotifier(LoginProvider.new);

class LoginProvider extends Notifier<void> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  @override
  void build() {
    debugPrint('LoginProvider');
  }
}
