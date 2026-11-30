import 'package:hive_ce/hive_ce.dart';
import 'package:mss_app/core/data/models/activity_model.dart';
import 'package:mss_app/core/data/models/bill_model.dart';
import 'package:mss_app/core/data/models/schedule_model.dart';
import 'package:mss_app/core/data/models/shop_model.dart';
import 'package:mss_app/core/data/models/ticket_model.dart';
import 'package:mss_app/core/data/models/user_model.dart';

/// Declare every type stored in Hive here, then run:
///
///   dart run build_runner build
///
/// This generates `hive_adapters.g.dart` (the adapters),
/// `hive_adapters.g.yaml` (the schema, which keeps type IDs stable: commit it)
/// and `hive_registrar.g.dart` (the `Hive.registerAdapters()` extension).
/// Append new types at the END of the list.
@GenerateAdapters(<AdapterSpec<dynamic>>[
  AdapterSpec<UserModel>(),
  AdapterSpec<ShopModel>(),
  AdapterSpec<BillModel>(),
  AdapterSpec<PaymentMethod>(),
  AdapterSpec<ActivityModel>(),
  AdapterSpec<ActivityType>(),
  AdapterSpec<TicketModel>(),
  AdapterSpec<TicketStatus>(),
  AdapterSpec<ScheduleModel>(),
])
part 'hive_adapters.g.dart';
