import 'package:flutter/foundation.dart';
import 'package:mss_app/core/data/mock/mock_backend.dart';
import 'package:mss_app/core/data/models/user_model.dart';
import 'package:mss_app/core/data/repositories/repository_utils.dart';
import 'package:mss_app/core/network/api_result.dart';
import 'package:mss_app/core/storage/local_storage.dart';

/// Session + account management. A [Listenable] so the router can react to
/// sign-in / sign-out.
abstract interface class AuthRepository implements Listenable {
  UserModel? get currentUser;
  bool get isSignedIn;
  bool get onboardingSeen;
  Future<void> completeOnboarding();

  /// [phone] may also be an email address.
  Future<ApiResult<UserModel>> signIn({
    required String phone,
    required String password,
  });
  Future<ApiResult<UserModel>> signUp({
    required String name,
    required String phone,
    required String email,
    required String password,
  });
  Future<void> signOut();
}

class AuthRepositoryImpl extends ChangeNotifier implements AuthRepository {
  AuthRepositoryImpl({required this._backend, required this._storage}) {
    final phone = _storage.sessionPhone;
    _user = phone == null ? null : _backend.user(phone);
    _backend.addListener(_refreshUser);
  }

  final MockBackend _backend;
  final LocalStorage _storage;
  UserModel? _user;

  void _refreshUser() {
    final phone = _user?.phone;
    if (phone == null) return;
    _user = _backend.user(phone);
  }

  @override
  UserModel? get currentUser => _user;

  @override
  bool get isSignedIn => _user != null;

  @override
  bool get onboardingSeen => _storage.onboardingSeen;

  @override
  Future<void> completeOnboarding() async {
    await _storage.setOnboardingSeen();
    notifyListeners();
  }

  @override
  Future<ApiResult<UserModel>> signIn({
    required String phone,
    required String password,
  }) async {
    final result = await guard(() => _backend.signIn(phone, password));
    if (result case Success(:final data)) await _start(data);
    return result;
  }

  @override
  Future<ApiResult<UserModel>> signUp({
    required String name,
    required String phone,
    required String email,
    required String password,
  }) async {
    final result = await guard(
      () => _backend.signUp(
        name: name,
        phone: phone,
        email: email,
        password: password,
      ),
    );
    if (result case Success(:final data)) await _start(data);
    return result;
  }

  Future<void> _start(UserModel user) async {
    _user = user;
    await _storage.setSessionPhone(user.phone);
    // A real backend would return a JWT; the interceptor sends it.
    await _storage.setToken('mock-token-${user.phone}');
    notifyListeners();
  }

  @override
  Future<void> signOut() async {
    _user = null;
    await _storage.setSessionPhone(null);
    await _storage.clearToken();
    notifyListeners();
  }

  @override
  void dispose() {
    _backend.removeListener(_refreshUser);
    super.dispose();
  }
}
