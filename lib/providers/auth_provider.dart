import 'package:flutter/material.dart';
import 'package:flutter_demo/models/auth_model.dart';
import 'package:flutter_demo/services/auth_service.dart';

class AuthProvider extends ChangeNotifier {
  AuthModel? auth;
  Future<void> RequestSignUp({
    required String name,
    required String email,
    required String password,
    required String phone,
  }) async {
    auth = await AuthService.SignUp(
      name: name,
      email: email,
      password: password,
      phone: phone,
    );
  }

  Future<void> RequestLogIn({
    required String email,
    required String password,
  }) async {
    auth = await AuthService.Login(email: email, password: password);
  }
}
