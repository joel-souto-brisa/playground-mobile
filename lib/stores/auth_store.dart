import 'dart:async';

import 'package:flutter_application_1/service/auth_service.dart';
import 'package:mobx/mobx.dart';

part 'auth_store.g.dart';

class AuthStore extends _AuthStore with _$AuthStore {
  AuthStore(
    super._authService, 
    {super.onLogout}
  );
}

abstract class _AuthStore with Store {
  _AuthStore(this._authService, {this.onLogout});

  final AuthService _authService;
  final FutureOr<void> Function()? onLogout;

  @observable
  bool isLoading = false;

  @observable
  bool isLoggedIn = false;

  @observable
  String? errorMessage;

  @action
  Future<void> restoreSession() async {
    isLoading = true;
    errorMessage = null;
    try {
      isLoggedIn = await _authService.isUserLoggedIn();
    } catch (error) {
      isLoggedIn = false;
      errorMessage = error is Exception
          ? _messageFrom(error)
          : 'Não foi possível restaurar a sessão.';
    } finally {
      isLoading = false;
    }
  }

  @action
  Future<bool> login(String email, String password) async {
    isLoading = true;
    errorMessage = null;
    try {
      await _authService.doLogin(email, password);
      isLoggedIn = true;
      return true;
    } on Exception catch (error) {
      errorMessage = _messageFrom(error);
      return false;
    } finally {
      isLoading = false;
    }
  }

  @action
  Future<bool> register(String email, String password) async {
    isLoading = true;
    errorMessage = null;
    try {
      await _authService.doRegister(email, password);
      return true;
    } on Exception catch (error) {
      errorMessage = _messageFrom(error);
      return false;
    } finally {
      isLoading = false;
    }
  }

  @action
  Future<bool> logout() async {
    isLoading = true;
    errorMessage = null;
    try {
      await _authService.logout();
      isLoggedIn = false;
      await onLogout?.call();
      return true;
    } on Exception catch (error) {
      errorMessage = _messageFrom(error);
      return false;
    } finally {
      isLoading = false;
    }
  }

  String _messageFrom(Exception error) =>
      error.toString().replaceFirst('Exception: ', '');
}
