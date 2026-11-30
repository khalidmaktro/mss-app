import 'package:mss_app/core/base/base_view_model.dart';
import 'package:mss_app/core/data/repositories/auth_repository.dart';
import 'package:mss_app/core/localization/l10n/app_localizations.dart';
import 'package:mss_app/core/network/api_result.dart';
import 'package:mss_app/core/utils/validators.dart';

class SignInViewModel extends BaseViewModel {
  SignInViewModel(this._auth);

  final AuthRepository _auth;

  String? phoneError;
  String? passwordError;
  bool obscure = true;

  /// Phone or email login (Figma "Login method" switch).
  bool useEmail = false;

  void setUseEmail(bool value) {
    if (useEmail == value) return;
    useEmail = value;
    phoneError = null;
    passwordError = null;
    setIdle();
  }

  void toggleObscure() {
    obscure = !obscure;
    refreshUi();
  }

  void clearPhoneError() {
    if (phoneError == null) return;
    phoneError = null;
    refreshUi();
  }

  void clearPasswordError() {
    if (passwordError == null) return;
    passwordError = null;
    refreshUi();
  }

  void clearErrors() {
    if (phoneError == null && passwordError == null && !hasError) return;
    phoneError = null;
    passwordError = null;
    setIdle();
  }

  /// Returns true on success; the router then navigates to Home.
  Future<bool> submit({
    required String phone,
    required String password,
    required AppLocalizations l10n,
  }) async {
    phoneError = useEmail
        ? Validators.email(phone, l10n)
        : Validators.phone(phone, l10n);
    passwordError = Validators.required(password, l10n);
    if (phoneError != null || passwordError != null) {
      refreshUi();
      return false;
    }
    setLoading();
    final result = await _auth.signIn(
      phone: useEmail ? phone.trim() : Validators.normalizePhone(phone),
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
