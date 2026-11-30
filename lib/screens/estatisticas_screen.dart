import 'package:flutter/material.dart';
import '../models/habito.dart';

class EstatisticasScreen extends StatelessWidget {
  final List<Habito> habitos;

  const EstatisticasScreen({super.key, required this.habitos});

  @override
  Widget build(BuildContext context) {
    final concluidosHoje = habitos.where((h) => h.concluidoHoje()).length;
    final pontos = concluidosHoje * 10;
    final percentual =
        habitos.isEmpty ? 0.0 : concluidosHoje / habitos.length;

    return Scaffold(
      appBar: AppBar(title: const Text('Minhas estatísticas')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: const Color(0xFFE5F2E3),
              borderRadius: BorderRadius.circular(22),
            ),
            child: Column(
              children: [
                const Icon(Icons.emoji_events_outlined,
                    size: 54, color: Color(0xFF2E7D32)),
                const SizedBox(height: 8),
                Text('$pontos pontos',
                    style: const TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF204D27))),
                const Text('Pontuação de hoje'),
              ],
            ),
          ),
          const SizedBox(height: 20),
          _statCard('Hábitos cadastrados', '${habitos.length}', Icons.list_alt),
          _statCard('Concluídos hoje', '$concluidosHoje', Icons.check_circle_outline),
          _statCard('Progresso diário', '${(percentual * 100).round()}%',
              Icons.trending_up),
          const SizedBox(height: 18),
          const Text(
            'Como funciona a pontuação?',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          const Text(
            'Cada hábito marcado como concluído vale 10 pontos no dia. '
            'A pontuação é calculada novamente conforme você atualiza sua lista.',
          ),
        ],
      ),
    );
  }

  Widget _statCard(String titulo, String valor, IconData icone) {
    return Card(
      elevation: 0,
      color: Colors.white,
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: Icon(icone, color: const Color(0xFF2E7D32), size: 30),
        title: Text(titulo),
        trailing: Text(valor,
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
      ),
    );
  }
}
