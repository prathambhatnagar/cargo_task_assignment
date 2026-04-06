import 'package:flutter/material.dart';
import 'package:shipment_tracking_dashboard/core/utils.dart';
import 'package:shipment_tracking_dashboard/domain/entities/shipment_entity.dart';
import 'package:shipment_tracking_dashboard/presentation/widgets/shipment_card.dart';

class ShipmentTile extends StatelessWidget {
  final ShipmentEntity shipment;

  const ShipmentTile({super.key, required this.shipment});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        showDialog(
          context: context,
          builder: (context) {
            return AlertDialog(
              title: Text('ShipmentInfo'),
              actions: [
                ElevatedButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  child: Text('close'),
                ),
              ],
              content: ShipmentCard(shipment: shipment),
            );
          },
        );
      },
      child: Card(
        elevation: 3,
        margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 8),

              Text(shipment.customerName, style: const TextStyle(fontSize: 14)),
              Text(shipment.phone, style: const TextStyle(color: Colors.grey)),

              const SizedBox(height: 8),
              Text(
                "Pickup: ${formatDate(shipment.pickupDate)}",
                style: const TextStyle(fontSize: 12),
              ),
              Text(
                "Delivery: ${formatDate(shipment.expectedDeliveryDate)}",
                style: const TextStyle(fontSize: 12),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: getStatusColor(shipment.status),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      shipment.status,
                      style: const TextStyle(color: Colors.white, fontSize: 12),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
