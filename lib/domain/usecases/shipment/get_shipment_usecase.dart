import 'package:dartz/dartz.dart';
import 'package:shipment_tracking_dashboard/core/error/failure.dart';
import 'package:shipment_tracking_dashboard/core/usecase/usecase.dart';
import 'package:shipment_tracking_dashboard/domain/entities/shipment_entity.dart';
import 'package:shipment_tracking_dashboard/domain/repositories/shipment_repo.dart';

class GetShipmentUsecase extends Usecase<List<ShipmentEntity>, NoParam> {
  GetShipmentUsecase({required this.shipmentRepo});
  ShipmentRepo shipmentRepo;

  @override
  Future<Either<Failure, List<ShipmentEntity>>> call({
    required NoParam param,
  }) async {
    return await shipmentRepo.getShipment();
  }
}
