import 'package:dartz/dartz.dart';
import 'package:shipment_tracking_dashboard/core/error/failure.dart';

abstract class Usecase<ReturnType, Param> {
  Future<Either<Failure, ReturnType>> call({required Param param});
}

class NoParam {}
