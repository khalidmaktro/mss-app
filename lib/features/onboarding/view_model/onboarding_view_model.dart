import 'package:mss_app/core/base/base_view_model.dart';
import 'package:mss_app/core/data/repositories/auth_repository.dart';

class OnboardingViewModel extends BaseViewModel {
  OnboardingViewModel(this._auth);

  static const int pageCount = 3;

  final AuthRepository _auth;
  int _page = 0;

  int get page => _page;
  bool get isLast => _page == pageCount - 1;

  void setPage(int page) {
    if (page == _page) return;
    _page = page;
    refreshUi();
  }

  /// Marks onboarding as seen; the router then shows Sign In.
  Future<void> finish() => _auth.completeOnboarding();
}
