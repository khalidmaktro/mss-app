import 'package:flutter/foundation.dart';
import 'package:mss_app/core/base/base_view_model.dart';

/// A ViewModel that loads data and silently reloads whenever its
/// repository reports a change (e.g. a payment made on another screen).
abstract class LiveViewModel extends BaseViewModel {
  LiveViewModel(this._changes);

  final Listenable _changes;
  bool _started = false;

  /// Starts listening and performs the first load. Safe to call twice.
  void init() {
    if (_started) return;
    _started = true;
    _changes.addListener(_onChange);
    load();
  }

  /// Loads data. When [silent] is true, keep showing current content.
  Future<void> load({bool silent = false});

  void _onChange() {
    if (!isDisposed) load(silent: true);
  }

  @override
  void dispose() {
    if (_started) _changes.removeListener(_onChange);
    super.dispose();
  }
}
