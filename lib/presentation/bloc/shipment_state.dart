import 'package:shipment_tracking_dashboard/domain/entities/shipment_entity.dart';

abstract class ShipmentState {}

class ShipmentLoadedState extends ShipmentState {
  ShipmentLoadedState({required this.shipments});
  final List<ShipmentEntity> shipments;
}

class ShipmentLoadingState extends ShipmentState {}

class ShipmentErrorState extends ShipmentState {
  ShipmentErrorState({required this.message});
  String message;
}
