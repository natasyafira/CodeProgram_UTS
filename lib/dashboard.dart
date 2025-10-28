import 'package:flutter/material.dart';

class DashboardPage extends StatelessWidget {
  final String role; // role dikirim dari login

  const DashboardPage({super.key, required this.role});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Dashboard - Selamat Datang $role"),
        backgroundColor: Colors.green[700],
        actions: [
          IconButton(
            onPressed: () {
              Navigator.pushReplacementNamed(context, "/");
            },
            icon: const Icon(Icons.logout),
          )
        ],
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF004D40), Color(0xFF1B5E20)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: GridView.count(
          crossAxisCount: 2,
          padding: const EdgeInsets.all(16),
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          children: _buildMenu(context, role),
        ),
      ),
    );
  }

  List<Widget> _buildMenu(BuildContext context, String role) {
    if (role == "Admin") {
      return [
        _menuCard(Icons.people, "Data Santri", onTap: () => Navigator.pushNamed(context, '/santri')),
        _menuCard(Icons.book, "Mata Pelajaran"),
        _menuCard(Icons.settings, "Konfigurasi Bobot"),
        _menuCard(Icons.sync, "Sinkronisasi"),
      ];
    } else if (role == "Ustadz") {
      return [
        _menuCard(Icons.edit, "Input Penilaian"),
        _menuCard(Icons.assignment, "Rekap Rapor"),
        _menuCard(Icons.bar_chart, "Grafik Tahfidz"),
      ];
    } else if (role == "Wali Santri") {
      return [
        _menuCard(Icons.assignment_ind, "Lihat Rapor"),
        _menuCard(Icons.bar_chart, "Perkembangan Tahfidz"),
      ];
    } else {
      return [_menuCard(Icons.error, "Role tidak dikenali")];
    }
  }

  Widget _menuCard(IconData icon, String title, {VoidCallback? onTap}) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 6,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 48, color: Colors.green[700]),
              const SizedBox(height: 12),
              Text(
                title,
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ],
          ),
        ),
      ),
    );
  }
}