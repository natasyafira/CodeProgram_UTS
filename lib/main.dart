import 'package:flutter/material.dart';
import 'login.dart';
import 'dashboard.dart';
import 'santri_list.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "e-Penilaian Santri",
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      routes: {
        '/': (context) => const LoginPage(),
        '/dashboard': (context) {
          final role = ModalRoute.of(context)!.settings.arguments as String;
          return DashboardPage(role: role);
        },
        '/santri': (context) => const SantriListPage(),
      },
    );
  }
}