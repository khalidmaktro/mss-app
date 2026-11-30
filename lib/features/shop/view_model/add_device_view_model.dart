import 'package:mss_app/core/base/base_view_model.dart';
import 'package:mss_app/core/data/models/shop_model.dart';
import 'package:mss_app/core/data/repositories/shop_repository.dart';
import 'package:mss_app/core/localization/l10n/app_localizations.dart';
import 'package:mss_app/core/network/api_result.dart';
import 'package:mss_app/core/utils/validators.dart';

class AddDeviceViewModel extends BaseViewModel {
  AddDeviceViewModel(this._shops);

  final ShopRepository _shops;

  String? nameError;
  String? addressError;
  String? imeiError;

  /// Returns the created shop, or null if validation / the request failed.
  Future<ShopModel?> submit({
    required String name,
    required String address,
    required String imei,
    required AppLocalizations l10n,
  }) async {
    nameError = Validators.required(name, l10n);
    addressError = Validators.required(address, l10n);
    imeiError = Validators.imei(imei, l10n);
    if (nameError != null || addressError != null || imeiError != null) {
      refreshUi();
      return null;
    }
    setLoading();
    final result = await _shops.addDevice(
      name: name,
      address: address,
      imei: imei.replaceAll(RegExp(r'\s'), ''),
    );
    switch (result) {
      case Success(:final data):
        setSuccess();
        return data;
      case Failure(:final exception):
        setError(exception.toString(), error: exception);
        return null;
    }
  }
}
