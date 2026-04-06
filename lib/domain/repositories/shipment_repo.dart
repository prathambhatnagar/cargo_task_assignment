import 'package:dartz/dartz.dart';
import 'package:shipment_tracking_dashboard/core/error/failure.dart';
import 'package:shipment_tracking_dashboard/domain/entities/shipment_entity.dart';

abstract class ShipmentRepo {
  Future<Either<Failure, List<ShipmentEntity>>> getShipment();
}
