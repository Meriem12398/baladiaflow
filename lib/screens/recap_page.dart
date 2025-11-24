import 'package:flutter/material.dart';

class RecapPage extends StatelessWidget {
  final String service;
  final DateTime date;
  final String slot;

  const RecapPage({
    super.key,
    required this.service,
    required this.date,
    required this.slot,
  });

  String _formatDate(DateTime d) {
    return '${d.day}/${d.month}/${d.year}';
  }

  @override
  Widget build(BuildContext context) {
    final String ticketNumber = 'BF-${date.year}${date.month}${date.day}-007';

    return Scaffold(
      appBar: AppBar(title: const Text('Récapitulatif du RDV')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Service : $service'),
                    const SizedBox(height: 8),
                    Text('Date : ${_formatDate(date)}'),
                    const SizedBox(height: 8),
                    Text('Horaire : $slot'),
                    const SizedBox(height: 8),
                    Text('Numéro de ticket : $ticketNumber'),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),
            Center(
              child: Column(
                children: [
                  const Text(
                    'Votre QR code (exemple)',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 12),
                  Container(
                    width: 150,
                    height: 150,
                    decoration: BoxDecoration(
                      border: Border.all(),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(Icons.qr_code_2, size: 100),
                  ),
                ],
              ),
            ),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () {
                  Navigator.pushNamed(context, '/queue');
                },
                icon: const Icon(Icons.people),
                label: const Padding(
                  padding: EdgeInsets.symmetric(vertical: 16.0),
                  child: Text('Voir la file d’attente'),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
