// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'shipment.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class ShipmentAdapter extends TypeAdapter<ShipmentModel> {
  @override
  final int typeId = 0;

  @override
  ShipmentModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return ShipmentModel(
      trackingId: fields[0] as String,
      customerName: fields[1] as String,
      phone: fields[2] as String,
      pickupDate: fields[3] as DateTime,
      expectedDeliveryDate: fields[4] as DateTime,
      status: fields[5] as String,
    );
  }

  @override
  void write(BinaryWriter writer, ShipmentModel obj) {
    writer
      ..writeByte(6)
      ..writeByte(0)
      ..write(obj.trackingId)
      ..writeByte(1)
      ..write(obj.customerName)
      ..writeByte(2)
      ..write(obj.phone)
      ..writeByte(3)
      ..write(obj.pickupDate)
      ..writeByte(4)
      ..write(obj.expectedDeliveryDate)
      ..writeByte(5)
      ..write(obj.status);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ShipmentAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
