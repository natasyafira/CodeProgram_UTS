import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'models/student.dart';
import 'santri_detail.dart';

class SantriListPage extends StatefulWidget {
  const SantriListPage({super.key});

  @override
  State<SantriListPage> createState() => _SantriListPageState();
}

class _SantriListPageState extends State<SantriListPage> {
  List<Student> students = [];
  bool loading = true;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    try {
      final jsonStr = await rootBundle.loadString('assets/data/santri.json');
      final List<dynamic> data = json.decode(jsonStr) as List<dynamic>;
      students = data.map((e) => Student.fromJson(e as Map<String, dynamic>)).toList();
    } catch (e) {
      // fallback: empty list
      students = [];
    }
    setState(() => loading = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Data Santri'), backgroundColor: Colors.green[700]),
      body: loading
          ? const Center(child: CircularProgressIndicator())
          : Padding(
              padding: const EdgeInsets.all(12.0),
              child: GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 12,
                  crossAxisSpacing: 12,
                  childAspectRatio: 3 / 4,
                ),
                itemCount: students.length,
                itemBuilder: (context, index) {
                  final s = students[index];
                  return Card(
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    elevation: 4,
                    child: InkWell(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => SantriDetailPage(student: s)),
                        );
                      },
                      borderRadius: BorderRadius.circular(12),
                      child: Padding(
                        padding: const EdgeInsets.all(12.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            CircleAvatar(
                              radius: 28,
                              backgroundColor: Colors.green[100],
                              child: Text(s.name.substring(0, 1).toUpperCase(), style: const TextStyle(fontSize: 24, color: Colors.green)),
                            ),
                            const SizedBox(height: 12),
                            Text(s.name, style: const TextStyle(fontWeight: FontWeight.bold)),
                            const SizedBox(height: 6),
                            Text('Kelas: ${s.kelas}'),
                            const SizedBox(height: 6),
                            Expanded(child: Text(s.alamat, overflow: TextOverflow.ellipsis)),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
    );
  }
}
