import 'package:flutter/material.dart';

import 'screens/ekran_popisa.dart';

void main() {
  runApp(const FilmotekaApp());
}

class FilmotekaApp extends StatelessWidget {
  const FilmotekaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Filmoteka',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorSchemeSeed: Colors.indigo,
        useMaterial3: true,
      ),
      home: const MovieListScreen(),
    );
  }
}