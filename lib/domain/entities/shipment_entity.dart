class ShipmentEntity {
  const ShipmentEntity({
    required this.trackingId,
    required this.customerName,
    required this.phone,
    required this.pickupDate,
    required this.expectedDeliveryDate,
    required this.status,
  });

  final String trackingId;
  final String customerName;
  final String phone;
  final DateTime pickupDate;
  final DateTime expectedDeliveryDate;
  final String status;
}
