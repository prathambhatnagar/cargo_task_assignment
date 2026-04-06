import 'package:hive_flutter/adapters.dart';
import 'package:shipment_tracking_dashboard/domain/entities/shipment_entity.dart';

part 'shipment.g.dart';

@HiveType(typeId: 0)
class ShipmentModel {
  const ShipmentModel({
    required this.trackingId,
    required this.customerName,
    required this.phone,
    required this.pickupDate,
    required this.expectedDeliveryDate,
    required this.status,
  });

  @HiveField(0)
  final String trackingId;
  @HiveField(1)
  final String customerName;
  @HiveField(2)
  final String phone;
  @HiveField(3)
  final DateTime pickupDate;
  @HiveField(4)
  final DateTime expectedDeliveryDate;
  @HiveField(5)
  final String status;

  factory ShipmentModel.fromJson(Map<String, dynamic> json) {
    return ShipmentModel(
      trackingId: json['tracking_id'],
      customerName: json['customer_name'],
      phone: json['phone'],
      pickupDate: DateTime.parse(json['pickup_date']),
      expectedDeliveryDate: DateTime(json['expected_delivery_date']),
      status: json['staus'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'tracking_id': trackingId,
      'customer_name': customerName,
      'phone': phone,
      'pickup_date': pickupDate,
      'expected_delivery_date': expectedDeliveryDate,
      'status': status,
    };
  }

  ShipmentEntity toEntity() {
    return ShipmentEntity(
      trackingId: trackingId,
      customerName: customerName,
      phone: phone,
      pickupDate: pickupDate,
      expectedDeliveryDate: expectedDeliveryDate,
      status: status,
    );
  }
}
