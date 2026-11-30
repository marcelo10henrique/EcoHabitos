import 'package:flutter/material.dart';

class DicasScreen extends StatelessWidget {
  const DicasScreen({super.key});

  static const List<Map<String, String>> dicas = [
    {
      'titulo': 'Economize água',
      'texto': 'Feche a torneira enquanto escova os dentes e reduza o tempo do banho.',
      'icone': 'agua',
    },
    {
      'titulo': 'Use menos plástico',
      'texto': 'Leve uma garrafa reutilizável e uma sacola retornável ao sair.',
      'icone': 'plastico',
    },
    {
      'titulo': 'Separe os resíduos',
      'texto': 'Separe papel, plástico, metal e vidro conforme a coleta da sua região.',
      'icone': 'reciclagem',
    },
    {
      'titulo': 'Poupe energia',
      'texto': 'Apague as luzes ao sair e desligue aparelhos que não estiver usando.',
      'icone': 'energia',
    },
    {
      'titulo': 'Prefira deslocamentos sustentáveis',
      'texto': 'Quando for possível, caminhe, pedale ou compartilhe caronas.',
      'icone': 'mobilidade',
    },
  ];

  IconData _icone(String tipo) {
    switch (tipo) {
      case 'agua':
        return Icons.water_drop_outlined;
      case 'plastico':
        return Icons.shopping_bag_outlined;
      case 'reciclagem':
        return Icons.recycling;
      case 'energia':
        return Icons.bolt_outlined;
      default:
        return Icons.directions_bike_outlined;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Dicas sustentáveis')),
      body: ListView.builder(
        padding: const EdgeInsets.all(20),
        itemCount: dicas.length,
        itemBuilder: (context, index) {
          final dica = dicas[index];
          return Card(
            elevation: 0,
            color: Colors.white,
            margin: const EdgeInsets.only(bottom: 14),
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(18)),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CircleAvatar(
                    backgroundColor: const Color(0xFFE5F2E3),
                    child: Icon(_icone(dica['icone']!),
                        color: const Color(0xFF2E7D32)),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(dica['titulo']!,
                            style: const TextStyle(
                                fontWeight: FontWeight.bold, fontSize: 16)),
                        const SizedBox(height: 5),
                        Text(dica['texto']!),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
