import 'package:flutter/material.dart';

String formatDate(DateTime date) {
  return "${date.day}/${date.month}/${date.year}";
}

Color getStatusColor(String status) {
  switch (status) {
    case 'Delivered':
      return Colors.green;
    case 'In Transit':
      return Colors.orange;
    case 'Out for Delivery':
      return Colors.blue;
    default:
      return Colors.grey;
  }
}
