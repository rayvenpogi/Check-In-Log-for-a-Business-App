import 'package:flutter/material.dart';
import 'dart:convert';
import '../models/checkin_model.dart';

class DetailScreen extends StatelessWidget {
  final CheckIn checkIn;

  const DetailScreen({super.key, required this.checkIn});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Check-In Details')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (checkIn.photoUrl.isNotEmpty)
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.memory(
                  base64Decode(checkIn.photoUrl),
                  height: 300,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
            const SizedBox(height: 20),
            _buildDetailRow('Business Name', checkIn.businessName),
            _buildDetailRow('Note', checkIn.note),
            _buildDetailRow('Queue Status', checkIn.queueStatus),
            _buildDetailRow('Patient Type', checkIn.patientType),
            _buildDetailRow(
              'Location',
              'Lat: ${checkIn.lat.toStringAsFixed(4)}, Lng: ${checkIn.lng.toStringAsFixed(4)}',
            ),
            _buildDetailRow('Created By', checkIn.createdBy),
            _buildDetailRow('Proof Label', checkIn.proofLabel),
            _buildDetailRow('Date', checkIn.createdAt.toString()),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
          ),
          const SizedBox(height: 4),
          Text(value, style: const TextStyle(fontSize: 16)),
          const Divider(),
        ],
      ),
    );
  }
}
