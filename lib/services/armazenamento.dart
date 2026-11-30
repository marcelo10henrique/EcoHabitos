import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/habito.dart';

class Armazenamento {
  static const String _chaveHabitos = 'lista_de_habitos';

  // Aqui transformamos a lista em texto JSON e guardamos no armazenamento do celular.
  Future<void> salvarHabitos(List<Habito> habitos) async {
    final preferencias = await SharedPreferences.getInstance();
    final dados = habitos.map((habito) => habito.toJson()).toList();
    await preferencias.setString(_chaveHabitos, jsonEncode(dados));
  }

  // Quando o app abre, buscamos o texto salvo e reconstruímos cada hábito.
  // Se ainda não existir nada salvo, começamos com uma lista vazia.
  Future<List<Habito>> carregarHabitos() async {
    final preferencias = await SharedPreferences.getInstance();
    final textoSalvo = preferencias.getString(_chaveHabitos);

    if (textoSalvo == null || textoSalvo.isEmpty) {
      return [];
    }

    final listaConvertida = jsonDecode(textoSalvo) as List;
    return listaConvertida
        .map((item) => Habito.fromJson(Map<String, dynamic>.from(item)))
        .toList();
  }
}
