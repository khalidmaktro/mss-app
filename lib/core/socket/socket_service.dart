import 'dart:async';

import 'package:mss_app/core/logger/app_logger.dart';
import 'package:mss_app/core/storage/local_storage.dart';
import 'package:socket_io_client/socket_io_client.dart' as io;

enum SocketStatus { connecting, connected, disconnected, error }

typedef SocketEventHandler = void Function(dynamic data);

/// App-wide Socket.IO connection. Registered as a lazy singleton in get_it.
///
/// Handlers registered with [on] survive reconnects and `connect()` calls,
/// because they are re-attached every time a new socket is created.
class SocketService {
  SocketService({required this._url, required this._storage});

  final String _url;
  final LocalStorage _storage;

  io.Socket? _socket;
  final Map<String, SocketEventHandler> _handlers =
      <String, SocketEventHandler>{};
  final StreamController<SocketStatus> _statusController =
      StreamController<SocketStatus>.broadcast();

  SocketStatus _status = SocketStatus.disconnected;

  SocketStatus get status => _status;
  Stream<SocketStatus> get statusStream => _statusController.stream;
  bool get isConnected => _socket?.connected ?? false;

  void connect() {
    if (_socket != null) {
      if (!isConnected) _socket!.connect();
      return;
    }

    _setStatus(SocketStatus.connecting);
    AppLogger.i('Socket connecting to $_url');

    final builder = io.OptionBuilder()
        .setTransports(<String>['websocket'])
        .disableAutoConnect()
        .enableReconnection()
        // A fresh Manager each time, so connect() works after disconnect().
        .enableForceNew();

    final token = _storage.token;
    if (token != null && token.isNotEmpty) {
      builder
        ..setAuth(<String, String>{'token': token})
        ..setExtraHeaders(<String, String>{'Authorization': 'Bearer $token'});
    }

    final socket = io.io(_url, builder.build());
    _socket = socket;

    socket
      ..onConnect((_) {
        AppLogger.i('Socket connected (id: ${socket.id})');
        _setStatus(SocketStatus.connected);
      })
      ..onDisconnect((dynamic reason) {
        AppLogger.w('Socket disconnected: $reason');
        _setStatus(SocketStatus.disconnected);
      })
      ..onConnectError((dynamic error) {
        AppLogger.e('Socket connect error', error);
        _setStatus(SocketStatus.error);
      })
      ..onError((dynamic error) {
        AppLogger.e('Socket error', error);
        _setStatus(SocketStatus.error);
      })
      ..onReconnect((dynamic attempt) {
        AppLogger.i('Socket reconnected (attempt: $attempt)');
        _setStatus(SocketStatus.connected);
      });

    _handlers.forEach(socket.on);
    socket.connect();
  }

  void disconnect() {
    final socket = _socket;
    if (socket == null) return;
    AppLogger.i('Socket disconnecting');
    _socket = null;
    socket
      ..disconnect()
      ..dispose();
    _setStatus(SocketStatus.disconnected);
  }

  void emit(String event, [Object? data]) {
    if (!isConnected) {
      AppLogger.w('Socket emit "$event" skipped: not connected');
      return;
    }
    AppLogger.d('Socket emit "$event": $data');
    _socket!.emit(event, data);
  }

  void on(String event, SocketEventHandler handler) {
    _handlers[event] = handler;
    _socket?.on(event, handler);
  }

  void off(String event) {
    _handlers.remove(event);
    _socket?.off(event);
  }

  void _setStatus(SocketStatus status) {
    if (_status == status) return;
    _status = status;
    if (!_statusController.isClosed) _statusController.add(status);
  }

  Future<void> dispose() async {
    disconnect();
    await _statusController.close();
  }
}
