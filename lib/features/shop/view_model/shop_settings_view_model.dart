import 'package:mss_app/core/base/base_view_model.dart';
import 'package:mss_app/core/data/models/shop_model.dart';
import 'package:mss_app/core/data/repositories/auth_repository.dart';
import 'package:mss_app/core/data/repositories/shop_repository.dart';
import 'package:mss_app/core/localization/l10n/app_localizations.dart';
import 'package:mss_app/core/network/api_result.dart';
import 'package:mss_app/core/utils/validators.dart';

/// Shop settings: name, address and alarm call numbers.
class ShopSettingsViewModel extends BaseViewModel {
  ShopSettingsViewModel({
    required this.shopId,
    required this._shops,
    required this._auth,
  }) {
    final s = _shops.cachedShop(shopId);
    _shop = s;
    numbers = <String>[...?s?.callNumbers];
  }

  /// Login number + up to two more.
  static const int maxNumbers = 3;

  final String shopId;
  final ShopRepository _shops;
  final AuthRepository _auth;

  ShopModel? _shop;
  late List<String> numbers;
  String? nameError;
  String? addressError;

  ShopModel? get shop => _shop;
  String get loginNumber => _auth.currentUser?.phone ?? '';
  int get totalNumbers => 1 + numbers.length;
  bool get canAddNumber => totalNumbers < maxNumbers;

  /// Returns an error text, or null when the number was added.
  String? addNumber(String input, AppLocalizations l10n) {
    final err = Validators.phone(input, l10n);
    if (err != null) return err;
    final n = Validators.normalizePhone(input);
    if (n == loginNumber || numbers.contains(n)) return l10n.numberAlreadyAdded;
    numbers = <String>[...numbers, n];
    refreshUi();
    return null;
  }

  void removeNumber(String n) {
    numbers = numbers.where((x) => x != n).toList();
    refreshUi();
  }

  Future<bool> save({
    required String name,
    required String address,
    required AppLocalizations l10n,
  }) async {
    nameError = Validators.required(name, l10n);
    addressError = Validators.required(address, l10n);
    if (nameError != null || addressError != null || _shop == null) {
      refreshUi();
      return false;
    }
    setLoading();
    final result = await _shops.updateShop(
      _shop!.copyWith(
        name: name.trim(),
        address: address.trim(),
        callNumbers: numbers,
      ),
    );
    switch (result) {
      case Success(:final data):
        _shop = data;
        setSuccess();
        return true;
      case Failure(:final exception):
        setError(exception.toString(), error: exception);
        return false;
    }
  }
}
