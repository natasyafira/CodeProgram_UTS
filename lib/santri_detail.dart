import 'package:flutter/material.dart';
import 'models/student.dart';

class SantriDetailPage extends StatelessWidget {
  final Student student;
  const SantriDetailPage({super.key, required this.student});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(student.name), backgroundColor: Colors.green[700]),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(radius: 36, backgroundColor: Colors.green[100], child: Text(student.name[0].toUpperCase(), style: const TextStyle(fontSize: 28, color: Colors.green))),
                const SizedBox(width: 16),
                Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(student.name, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 4),
                  Text('Kelas: ${student.kelas}'),
                ])
              ],
            ),
            const SizedBox(height: 16),
            const Text('Alamat', style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 6),
            Text(student.alamat),
            const SizedBox(height: 12),
            const Text('ID Santri', style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 6),
            Text(student.id),
          ],
        ),
      ),
    );
  }
}
