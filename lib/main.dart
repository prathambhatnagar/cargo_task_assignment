import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:shipment_tracking_dashboard/core/service_locator.dart/service_locator.dart';
import 'package:shipment_tracking_dashboard/domain/usecases/shipment/get_shipment_usecase.dart';
import 'package:shipment_tracking_dashboard/model/shipment.dart';
import 'package:shipment_tracking_dashboard/presentation/bloc/shipment_bloc.dart';
import 'package:shipment_tracking_dashboard/presentation/bloc/shipment_bloc_event.dart';
import 'package:shipment_tracking_dashboard/presentation/shipment_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await init();
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (create) =>
          ShipmentBloc(getShipmentUsecase: serviceLocator<GetShipmentUsecase>())
            ..add(GetShipmentEvent()),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        home: ShipmentScreen(),
      ),
    );
  }
}

Future<void> init() async {
  await Hive.initFlutter();
  await serviceLocatorInit();

  Hive.registerAdapter(ShipmentAdapter());
  await Hive.openBox('shipment');
  WidgetsFlutterBinding.ensureInitialized();

  final box = Hive.box('shipment');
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
