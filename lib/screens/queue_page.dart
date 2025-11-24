import 'package:flutter/material.dart';

class Ticket {
  final int number;
  final String status; // "Servi", "En cours", "En attente"

  Ticket(this.number, this.status);
}

class QueuePage extends StatelessWidget {
  const QueuePage({super.key});

  final int myTicketNumber = 7;

  List<Ticket> get _tickets => [
    Ticket(3, 'Servi'),
    Ticket(4, 'Servi'),
    Ticket(5, 'En cours'),
    Ticket(6, 'En attente'),
    Ticket(7, 'En attente'),
    Ticket(8, 'En attente'),
  ];

  @override
  Widget build(BuildContext context) {
    final myPosition =
        _tickets.indexWhere((t) => t.number == myTicketNumber) + 1;

    return Scaffold(
      appBar: AppBar(title: const Text('File d’attente')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Service : État civil',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text('Votre ticket : #$myTicketNumber'),
            Text('Votre position : $myPosition'),
            const SizedBox(height: 4),
            const Text('ETA estimée : ~20 minutes'),
            const SizedBox(height: 16),
            const Divider(),
            const SizedBox(height: 8),
            const Text(
              'Détail de la file :',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Expanded(
              child: ListView.separated(
                itemCount: _tickets.length,
                separatorBuilder: (_, __) => const Divider(height: 1),
                itemBuilder: (context, index) {
                  final t = _tickets[index];
                  final bool isMe = t.number == myTicketNumber;
                  return ListTile(
                    title: Text('Ticket #${t.number}'),
                    subtitle: Text(t.status),
                    tileColor: isMe
                        ? Colors.green.withOpacity(0.1)
                        : Colors.transparent,
                    trailing: isMe
                        ? const Text(
                            'Vous',
                            style: TextStyle(fontWeight: FontWeight.bold),
                          )
                        : null,
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
