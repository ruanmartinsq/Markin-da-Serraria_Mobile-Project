import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  final VoidCallback onThemeChanged;
  final bool temaEscuro;
  const HomeScreen({
    super.key,
    required this.onThemeChanged,
    required this.temaEscuro,
  });
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Markin da Serraria',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            Text('Controle de serviços', style: TextStyle(fontSize: 12)),
          ],
        ),
        actions: [
          IconButton(
            tooltip: widget.temaEscuro ? 'Usar tema claro' : 'Usar tema escuro',
            onPressed: widget.onThemeChanged,
            icon: Icon(widget.temaEscuro ? Icons.light_mode : Icons.dark_mode),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: const Center(
        child: Text('Tela Inicial - Projeto Markim da Serraria'),
      ),
    );
  }
}
