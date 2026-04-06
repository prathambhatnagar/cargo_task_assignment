import 'package:flutter/material.dart';
import 'package:shipment_tracking_dashboard/core/utils.dart';
import 'package:shipment_tracking_dashboard/domain/entities/shipment_entity.dart';

class ShipmentCard extends StatelessWidget {
  final ShipmentEntity shipment;

  const ShipmentCard({super.key, required this.shipment});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(12),
      child: Column(
        mainAxisSize: MainAxisSize.min,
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
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                shipment.trackingId,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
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
    );
  }
}
