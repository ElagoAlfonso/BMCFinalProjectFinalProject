import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class OrderCard extends StatelessWidget {
  final Map<String, dynamic> orderData;

  const OrderCard({super.key, required this.orderData});

  @override
  Widget build(BuildContext context) {
    final Timestamp? timestamp = orderData['createdAt'];
    final String formattedDate;

    if (timestamp != null) {
      formattedDate = DateFormat('MM/dd/yyyy - hh:mm a')
          .format(timestamp.toDate());
    } else {
      formattedDate = 'Date not available';
    }

    // Safely extract totalPrice, ensuring it's treated as a double
    double totalPrice = 0.0;
    final dynamic priceValue = orderData['totalPrice'];
    if (priceValue is num) {
      totalPrice = priceValue.toDouble();
    }

    return Card(
      // Removed explicit elevation to use global CardTheme settings
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Padding(
        padding: const EdgeInsets.all(12.0),

        child: ListTile(
          title: Text(
            // Use the safely extracted totalPrice
            'Total: ₱${totalPrice.toStringAsFixed(2)}',
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
          ),

          subtitle: Text(
            'Items: ${orderData['itemCount']}\n'
                'Status: ${orderData['status']}',
          ),

          trailing: Text(
            formattedDate,
            style: const TextStyle(fontSize: 12, color: Colors.grey),
          ),

          isThreeLine: true,
        ),
      ),
    );
  }
}