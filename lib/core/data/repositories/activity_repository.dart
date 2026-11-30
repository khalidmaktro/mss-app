import 'package:flutter/foundation.dart';
import 'package:mss_app/core/data/mock/mock_backend.dart';
import 'package:mss_app/core/data/models/activity_model.dart';
import 'package:mss_app/core/data/repositories/auth_repository.dart';
import 'package:mss_app/core/data/repositories/repository_utils.dart';
import 'package:mss_app/core/network/api_result.dart';

abstract interface class ActivityRepository {
  Listenable get changes;
  DateTime now();
  Future<ApiResult<List<ActivityModel>>> getActivities();
  int unreadCount();
  Future<void> markRead(String id);
}

class ActivityRepositoryImpl implements ActivityRepository {
  ActivityRepositoryImpl({required this._backend, required this._auth});

  final MockBackend _backend;
  final AuthRepository _auth;

  @override
  Listenable get changes => _backend;

  @override
  DateTime now() => _backend.now();

  @override
  Future<ApiResult<List<ActivityModel>>> getActivities() =>
      guard(() => _backend.fetchActivities(_auth.currentUser!.phone));

  @override
  int unreadCount() {
    final user = _auth.currentUser;
    if (user == null) return 0;
    return _backend.activitiesOf(user.phone).where((a) => !a.read).length;
  }

  @override
  Future<void> markRead(String id) => _backend.markActivityRead(id);
}
