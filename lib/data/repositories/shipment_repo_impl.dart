import 'package:dartz/dartz.dart';
import 'package:shipment_tracking_dashboard/core/error/failure.dart';
import 'package:shipment_tracking_dashboard/data/services/shipment_service.dart';
import 'package:shipment_tracking_dashboard/domain/entities/shipment_entity.dart';
import 'package:shipment_tracking_dashboard/domain/repositories/shipment_repo.dart';

class ShipmentRepoImpl extends ShipmentRepo {
  ShipmentRepoImpl({required this.shipmentService});
  ShipmentService shipmentService;
  @override
  Future<Either<Failure, List<ShipmentEntity>>> getShipment() async {
    try {
      final result = await shipmentService.getShipment();
      final shipments = result.map((e) => e.toEntity()).toList();
      return right(shipments);
    } catch (e) {
      return left(LocalDatabaseFailure(message: e.toString()));
    }
  }
}
