import 'package:flutter/material.dart';
import '../models/habito.dart';

class HabitoCard extends StatelessWidget {
  final Habito habito;
  final VoidCallback aoAlterar;
  final VoidCallback aoRemover;

  const HabitoCard({
    super.key,
    required this.habito,
    required this.aoAlterar,
    required this.aoRemover,
  });

  IconData _iconeCategoria() {
    switch (habito.categoria) {
      case 'Água':
        return Icons.water_drop_outlined;
      case 'Energia':
        return Icons.bolt_outlined;
      case 'Reciclagem':
        return Icons.recycling;
      case 'Consumo':
        return Icons.shopping_bag_outlined;
      default:
        return Icons.eco_outlined;
    }
  }

  @override
  Widget build(BuildContext context) {
    final concluido = habito.concluidoHoje();

    return Card(
      elevation: 0,
      color: Colors.white,
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        leading: CircleAvatar(
          backgroundColor: const Color(0xFFE5F2E3),
          child: Icon(_iconeCategoria(), color: const Color(0xFF2E7D32)),
        ),
        title: Text(
          habito.titulo,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            decoration: concluido ? TextDecoration.lineThrough : null,
          ),
        ),
        subtitle: Text(habito.descricao.isEmpty
            ? habito.categoria
            : '${habito.categoria} • ${habito.descricao}'),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(
              tooltip: 'Remover hábito',
              onPressed: aoRemover,
              icon: const Icon(Icons.delete_outline, color: Colors.redAccent),
            ),
            Checkbox(
              value: concluido,
              activeColor: const Color(0xFF2E7D32),
              onChanged: (_) => aoAlterar(),
            ),
          ],
        ),
      ),
    );
  }
}
