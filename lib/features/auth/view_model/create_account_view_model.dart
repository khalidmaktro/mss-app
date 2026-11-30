import 'package:mss_app/core/base/base_view_model.dart';
import 'package:mss_app/core/data/repositories/auth_repository.dart';
import 'package:mss_app/core/localization/l10n/app_localizations.dart';
import 'package:mss_app/core/network/api_result.dart';
import 'package:mss_app/core/utils/validators.dart';

class CreateAccountViewModel extends BaseViewModel {
  CreateAccountViewModel(this._auth);

  final AuthRepository _auth;

  String? nameError;
  String? phoneError;
  String? emailError;
  String? passwordError;
  String? confirmError;
  bool obscurePassword = true;
  bool obscureConfirm = true;

  void clearPhoneError() {
    if (phoneError == null) return;
    phoneError = null;
    refreshUi();
  }

  void togglePassword() {
    obscurePassword = !obscurePassword;
    refreshUi();
  }

  void toggleConfirm() {
    obscureConfirm = !obscureConfirm;
    refreshUi();
  }

  Future<bool> submit({
    required String name,
    required String phone,
    required String email,
    required String password,
    required String confirm,
    required AppLocalizations l10n,
  }) async {
    nameError = Validators.required(name, l10n);
    phoneError = Validators.phone(phone, l10n);
    emailError = Validators.email(email, l10n);
    passwordError = Validators.password(password, l10n);
    confirmError = confirm.isEmpty
        ? l10n.errorRequired
        : (confirm != password ? l10n.errorPasswordMismatch : null);
    if (<String?>[
      nameError,
      phoneError,
      emailError,
      passwordError,
      confirmError,
    ].any((e) => e != null)) {
      refreshUi();
      return false;
    }
    setLoading();
    final result = await _auth.signUp(
      name: name,
      phone: Validators.normalizePhone(phone),
      email: email,
      password: password,
    );
    switch (result) {
      case Success():
        setSuccess();
        return true;
      case Failure(:final exception):
        setError(exception.toString(), error: exception);
        return false;
    }
  }
}
