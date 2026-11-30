import 'package:flutter/foundation.dart';

enum ViewState { idle, loading, success, error }

/// Base class for every ViewModel.
///
/// Holds the screen's [ViewState] and error, and guards against calling
/// [notifyListeners] after the ViewModel has been disposed (e.g. when an
/// async call completes after the user left the screen).
abstract class BaseViewModel extends ChangeNotifier {
  ViewState _state = ViewState.idle;
  String? _errorMessage;
  Object? _error;
  bool _disposed = false;

  ViewState get state => _state;
  String? get errorMessage => _errorMessage;

  /// The original error object, so views can localize typed errors
  /// such as `ApiException`.
  Object? get error => _error;

  bool get isIdle => _state == ViewState.idle;
  bool get isLoading => _state == ViewState.loading;
  bool get isSuccess => _state == ViewState.success;
  bool get hasError => _state == ViewState.error;
  bool get isDisposed => _disposed;

  @protected
  void setLoading() => _update(ViewState.loading);

  @protected
  void setSuccess() => _update(ViewState.success);

  @protected
  void setIdle() => _update(ViewState.idle);

  @protected
  void setError(String message, {Object? error}) =>
      _update(ViewState.error, message: message, error: error);

  void _update(ViewState state, {String? message, Object? error}) {
    _state = state;
    _errorMessage = message;
    _error = error;
    notifyListeners();
  }

  /// Notify listeners without changing [state] (e.g. a toggle flipped).
  @protected
  void refreshUi() => notifyListeners();

  @override
  void notifyListeners() {
    if (_disposed) return;
    super.notifyListeners();
  }

  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }
}
