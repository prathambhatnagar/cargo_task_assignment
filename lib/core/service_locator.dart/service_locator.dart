import 'package:get_it/get_it.dart';
import 'package:shipment_tracking_dashboard/data/repositories/shipment_repo_impl.dart';
import 'package:shipment_tracking_dashboard/data/services/shipment_service.dart';
import 'package:shipment_tracking_dashboard/domain/repositories/shipment_repo.dart';
import 'package:shipment_tracking_dashboard/domain/usecases/shipment/get_shipment_usecase.dart';

final serviceLocator = GetIt.instance;

Future<void> serviceLocatorInit() async {
  serviceLocator.registerSingleton<ShipmentService>(ShipmentServiceImpl());

  serviceLocator.registerSingleton<ShipmentRepo>(
    ShipmentRepoImpl(shipmentService: serviceLocator<ShipmentService>()),
  );

  serviceLocator.registerSingleton<GetShipmentUsecase>(
    GetShipmentUsecase(shipmentRepo: serviceLocator<ShipmentRepo>()),
  );
}
