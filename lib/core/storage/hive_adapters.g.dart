// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'hive_adapters.dart';

// **************************************************************************
// AdaptersGenerator
// **************************************************************************

class UserModelAdapter extends TypeAdapter<UserModel> {
  @override
  final typeId = 0;

  @override
  UserModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return UserModel(
      phone: fields[0] as String,
      name: fields[1] as String,
      email: fields[2] as String,
      passwordHash: fields[3] as String,
      memberSince: fields[4] as DateTime,
      avatarAsset: fields[5] as String?,
    );
  }

  @override
  void write(BinaryWriter writer, UserModel obj) {
    writer
      ..writeByte(6)
      ..writeByte(0)
      ..write(obj.phone)
      ..writeByte(1)
      ..write(obj.name)
      ..writeByte(2)
      ..write(obj.email)
      ..writeByte(3)
      ..write(obj.passwordHash)
      ..writeByte(4)
      ..write(obj.memberSince)
      ..writeByte(5)
      ..write(obj.avatarAsset);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is UserModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class ShopModelAdapter extends TypeAdapter<ShopModel> {
  @override
  final typeId = 1;

  @override
  ShopModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return ShopModel(
      id: fields[0] as String,
      ownerPhone: fields[1] as String,
      name: fields[2] as String,
      address: fields[3] as String,
      imei: fields[4] as String,
      simNumber: fields[5] as String,
      installedAt: fields[6] as DateTime,
      firstSeenAt: fields[7] as DateTime,
      lastSeenAt: fields[8] as DateTime,
      online: fields[9] as bool,
      deviceActive: fields[10] as bool,
      alarmOn: fields[11] as bool,
      alertsOn: fields[12] as bool,
      colorIndex: (fields[13] as num).toInt(),
      dueAmount: fields[14] == null ? 0 : (fields[14] as num).toInt(),
      dueDate: fields[15] as DateTime?,
      scheduleEnabled: fields[16] == null ? false : fields[16] as bool,
      alarmChangedAt: fields[17] as DateTime?,
      callNumbers: fields[18] == null
          ? const <String>[]
          : (fields[18] as List).cast<String>(),
    );
  }

  @override
  void write(BinaryWriter writer, ShopModel obj) {
    writer
      ..writeByte(19)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.ownerPhone)
      ..writeByte(2)
      ..write(obj.name)
      ..writeByte(3)
      ..write(obj.address)
      ..writeByte(4)
      ..write(obj.imei)
      ..writeByte(5)
      ..write(obj.simNumber)
      ..writeByte(6)
      ..write(obj.installedAt)
      ..writeByte(7)
      ..write(obj.firstSeenAt)
      ..writeByte(8)
      ..write(obj.lastSeenAt)
      ..writeByte(9)
      ..write(obj.online)
      ..writeByte(10)
      ..write(obj.deviceActive)
      ..writeByte(11)
      ..write(obj.alarmOn)
      ..writeByte(12)
      ..write(obj.alertsOn)
      ..writeByte(13)
      ..write(obj.colorIndex)
      ..writeByte(14)
      ..write(obj.dueAmount)
      ..writeByte(15)
      ..write(obj.dueDate)
      ..writeByte(16)
      ..write(obj.scheduleEnabled)
      ..writeByte(17)
      ..write(obj.alarmChangedAt)
      ..writeByte(18)
      ..write(obj.callNumbers);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ShopModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class BillModelAdapter extends TypeAdapter<BillModel> {
  @override
  final typeId = 2;

  @override
  BillModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return BillModel(
      id: fields[0] as String,
      ownerPhone: fields[1] as String,
      month: fields[2] as DateTime,
      devices: (fields[3] as num).toInt(),
      perDevice: (fields[4] as num).toInt(),
      dueDate: fields[5] as DateTime,
      paidAt: fields[6] as DateTime?,
      method: fields[7] as PaymentMethod?,
    );
  }

  @override
  void write(BinaryWriter writer, BillModel obj) {
    writer
      ..writeByte(8)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.ownerPhone)
      ..writeByte(2)
      ..write(obj.month)
      ..writeByte(3)
      ..write(obj.devices)
      ..writeByte(4)
      ..write(obj.perDevice)
      ..writeByte(5)
      ..write(obj.dueDate)
      ..writeByte(6)
      ..write(obj.paidAt)
      ..writeByte(7)
      ..write(obj.method);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is BillModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class PaymentMethodAdapter extends TypeAdapter<PaymentMethod> {
  @override
  final typeId = 3;

  @override
  PaymentMethod read(BinaryReader reader) {
    switch (reader.readByte()) {
      case 0:
        return PaymentMethod.bkash;
      case 1:
        return PaymentMethod.nagad;
      case 2:
        return PaymentMethod.cash;
      default:
        return PaymentMethod.bkash;
    }
  }

  @override
  void write(BinaryWriter writer, PaymentMethod obj) {
    switch (obj) {
      case PaymentMethod.bkash:
        writer.writeByte(0);
      case PaymentMethod.nagad:
        writer.writeByte(1);
      case PaymentMethod.cash:
        writer.writeByte(2);
    }
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is PaymentMethodAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class ActivityModelAdapter extends TypeAdapter<ActivityModel> {
  @override
  final typeId = 4;

  @override
  ActivityModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return ActivityModel(
      id: fields[0] as String,
      ownerPhone: fields[1] as String,
      type: fields[2] as ActivityType,
      createdAt: fields[3] as DateTime,
      read: fields[4] as bool,
      shopName: fields[5] as String?,
      amount: (fields[6] as num?)?.toInt(),
      devices: (fields[7] as num?)?.toInt(),
      dueDate: fields[8] as DateTime?,
      month: fields[9] as DateTime?,
      method: fields[10] as PaymentMethod?,
    );
  }

  @override
  void write(BinaryWriter writer, ActivityModel obj) {
    writer
      ..writeByte(11)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.ownerPhone)
      ..writeByte(2)
      ..write(obj.type)
      ..writeByte(3)
      ..write(obj.createdAt)
      ..writeByte(4)
      ..write(obj.read)
      ..writeByte(5)
      ..write(obj.shopName)
      ..writeByte(6)
      ..write(obj.amount)
      ..writeByte(7)
      ..write(obj.devices)
      ..writeByte(8)
      ..write(obj.dueDate)
      ..writeByte(9)
      ..write(obj.month)
      ..writeByte(10)
      ..write(obj.method);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ActivityModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class ActivityTypeAdapter extends TypeAdapter<ActivityType> {
  @override
  final typeId = 5;

  @override
  ActivityType read(BinaryReader reader) {
    switch (reader.readByte()) {
      case 0:
        return ActivityType.paymentDue;
      case 1:
        return ActivityType.alarmTriggered;
      case 2:
        return ActivityType.alertsOff;
      case 3:
        return ActivityType.alertsOn;
      case 4:
        return ActivityType.paymentReceived;
      case 5:
        return ActivityType.deviceOnline;
      case 6:
        return ActivityType.deviceAdded;
      default:
        return ActivityType.paymentDue;
    }
  }

  @override
  void write(BinaryWriter writer, ActivityType obj) {
    switch (obj) {
      case ActivityType.paymentDue:
        writer.writeByte(0);
      case ActivityType.alarmTriggered:
        writer.writeByte(1);
      case ActivityType.alertsOff:
        writer.writeByte(2);
      case ActivityType.alertsOn:
        writer.writeByte(3);
      case ActivityType.paymentReceived:
        writer.writeByte(4);
      case ActivityType.deviceOnline:
        writer.writeByte(5);
      case ActivityType.deviceAdded:
        writer.writeByte(6);
    }
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ActivityTypeAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class TicketModelAdapter extends TypeAdapter<TicketModel> {
  @override
  final typeId = 6;

  @override
  TicketModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return TicketModel(
      id: fields[0] as String,
      ownerPhone: fields[1] as String,
      title: fields[2] as String,
      description: fields[3] as String,
      phone: fields[4] as String,
      createdAt: fields[5] as DateTime,
      status: fields[6] as TicketStatus,
      read: fields[7] as bool,
      attachmentName: fields[8] as String?,
      response: fields[9] as String?,
      respondedAt: fields[10] as DateTime?,
    );
  }

  @override
  void write(BinaryWriter writer, TicketModel obj) {
    writer
      ..writeByte(11)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.ownerPhone)
      ..writeByte(2)
      ..write(obj.title)
      ..writeByte(3)
      ..write(obj.description)
      ..writeByte(4)
      ..write(obj.phone)
      ..writeByte(5)
      ..write(obj.createdAt)
      ..writeByte(6)
      ..write(obj.status)
      ..writeByte(7)
      ..write(obj.read)
      ..writeByte(8)
      ..write(obj.attachmentName)
      ..writeByte(9)
      ..write(obj.response)
      ..writeByte(10)
      ..write(obj.respondedAt);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is TicketModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class TicketStatusAdapter extends TypeAdapter<TicketStatus> {
  @override
  final typeId = 7;

  @override
  TicketStatus read(BinaryReader reader) {
    switch (reader.readByte()) {
      case 0:
        return TicketStatus.open;
      case 1:
        return TicketStatus.answered;
      default:
        return TicketStatus.open;
    }
  }

  @override
  void write(BinaryWriter writer, TicketStatus obj) {
    switch (obj) {
      case TicketStatus.open:
        writer.writeByte(0);
      case TicketStatus.answered:
        writer.writeByte(1);
    }
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is TicketStatusAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class ScheduleModelAdapter extends TypeAdapter<ScheduleModel> {
  @override
  final typeId = 8;

  @override
  ScheduleModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return ScheduleModel(
      id: fields[0] as String,
      shopId: fields[1] as String,
      name: fields[2] as String,
      onEnabled: fields[3] as bool,
      onMinute: (fields[4] as num).toInt(),
      offEnabled: fields[5] as bool,
      offMinute: (fields[6] as num).toInt(),
      days: (fields[7] as List).cast<int>(),
      enabled: fields[8] as bool,
      createdAt: fields[9] as DateTime,
    );
  }

  @override
  void write(BinaryWriter writer, ScheduleModel obj) {
    writer
      ..writeByte(10)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.shopId)
      ..writeByte(2)
      ..write(obj.name)
      ..writeByte(3)
      ..write(obj.onEnabled)
      ..writeByte(4)
      ..write(obj.onMinute)
      ..writeByte(5)
      ..write(obj.offEnabled)
      ..writeByte(6)
      ..write(obj.offMinute)
      ..writeByte(7)
      ..write(obj.days)
      ..writeByte(8)
      ..write(obj.enabled)
      ..writeByte(9)
      ..write(obj.createdAt);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ScheduleModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
