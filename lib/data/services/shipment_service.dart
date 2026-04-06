import 'package:hive_flutter/adapters.dart';
import 'package:shipment_tracking_dashboard/model/shipment.dart';

abstract class ShipmentService {
  Future<List<ShipmentModel>> getShipment();
  Future<void> seedShipment();
}

class ShipmentServiceImpl extends ShipmentService {
  final _boxName = 'shipment';

  @override
  Future<List<ShipmentModel>> getShipment() async {
    final box = Hive.box(_boxName);
    return box.values.cast<ShipmentModel>().toList();
  }

  @override
  Future<void> seedShipment() async {
    final box = Hive.box(_boxName);
    if (box.isEmpty) {
      final mockData = [
        ShipmentModel(
          trackingId: 'TRK001',
          customerName: 'Pratham',
          phone: '9876543210',
          pickupDate: DateTime.now().subtract(Duration(days: 2)),
          expectedDeliveryDate: DateTime.now().add(Duration(days: 3)),
          status: 'In Transit',
        ),
        ShipmentModel(
          trackingId: 'TRK002',
          customerName: 'Rahul',
          phone: '9123456780',
          pickupDate: DateTime.now().subtract(Duration(days: 5)),
          expectedDeliveryDate: DateTime.now().add(Duration(days: 1)),
          status: 'Out for Delivery',
        ),
        ShipmentModel(
          trackingId: 'TRK003',
          customerName: 'Amit',
          phone: '9988776655',
          pickupDate: DateTime.now().subtract(Duration(days: 7)),
          expectedDeliveryDate: DateTime.now().subtract(Duration(days: 1)),
          status: 'Delivered',
        ),
      ];

      await box.addAll(mockData);
    }
  }
}
