import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shipment_tracking_dashboard/presentation/bloc/shipment_bloc.dart';
import 'package:shipment_tracking_dashboard/presentation/bloc/shipment_state.dart';
import 'package:shipment_tracking_dashboard/presentation/widgets/shipment_tile.dart';

class ShipmentScreen extends StatelessWidget {
  const ShipmentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Shipment Info')),
      body: BlocBuilder<ShipmentBloc, ShipmentState>(
        builder: (context, state) {
          if (state is ShipmentLoadingState) {
            return Center(child: CircularProgressIndicator());
          } else if (state is ShipmentErrorState) {
            return Center(child: Text(state.message));
          } else if (state is ShipmentLoadedState) {
            final list = state.shipments;
            log(list.length.toString());
            return ListView.builder(
              itemCount: list.length,
              itemBuilder: (context, index) {
                return ShipmentTile(shipment: list[index]);
              },
            );
          }
          return SizedBox.shrink();
        },
      ),
    );
  }
}
