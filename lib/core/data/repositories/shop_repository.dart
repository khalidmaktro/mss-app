import 'package:flutter/foundation.dart';
import 'package:mss_app/core/data/mock/mock_backend.dart';
import 'package:mss_app/core/data/models/shop_model.dart';
import 'package:mss_app/core/data/repositories/auth_repository.dart';
import 'package:mss_app/core/data/repositories/repository_utils.dart';
import 'package:mss_app/core/network/api_result.dart';

abstract interface class ShopRepository {
  /// Fires whenever shop data changes anywhere in the app.
  Listenable get changes;
  Future<ApiResult<List<ShopModel>>> getShops();
  ShopModel? cachedShop(String id);
  Future<ApiResult<ShopModel>> updateShop(ShopModel shop);
  Future<ApiResult<ShopModel>> addDevice({
    required String name,
    required String address,
    required String imei,
  });
}

class ShopRepositoryImpl implements ShopRepository {
  ShopRepositoryImpl({required this._backend, required this._auth});

  final MockBackend _backend;
  final AuthRepository _auth;

  String get _phone => _auth.currentUser!.phone;

  @override
  Listenable get changes => _backend;

  @override
  Future<ApiResult<List<ShopModel>>> getShops() =>
      guard(() => _backend.fetchShops(_phone));

  @override
  ShopModel? cachedShop(String id) {
    for (final s in _backend.shopsOf(_phone)) {
      if (s.id == id) return s;
    }
    return null;
  }

  @override
  Future<ApiResult<ShopModel>> updateShop(ShopModel shop) =>
      guard(() => _backend.updateShop(shop));

  @override
  Future<ApiResult<ShopModel>> addDevice({
    required String name,
    required String address,
    required String imei,
  }) => guard(
    () => _backend.addDevice(
      phone: _phone,
      name: name,
      address: address,
      imei: imei,
    ),
  );
}
