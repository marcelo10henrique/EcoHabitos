class Habito {
  final String id;
  final String titulo;
  final String descricao;
  final String categoria;
  final Set<String> diasConcluidos;

  Habito({
    required this.id,
    required this.titulo,
    required this.descricao,
    required this.categoria,
    Set<String>? diasConcluidos,
  }) : diasConcluidos = diasConcluidos ?? {};

  bool concluidoHoje() {
    final hoje = DateTime.now();
    final chave = '${hoje.year}-${hoje.month}-${hoje.day}';
    return diasConcluidos.contains(chave);
  }

  void alternarConclusaoHoje() {
    final hoje = DateTime.now();
    final chave = '${hoje.year}-${hoje.month}-${hoje.day}';
    if (diasConcluidos.contains(chave)) {
      diasConcluidos.remove(chave);
    } else {
      diasConcluidos.add(chave);
    }
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'titulo': titulo,
        'descricao': descricao,
        'categoria': categoria,
        'diasConcluidos': diasConcluidos.toList(),
      };

  factory Habito.fromJson(Map<String, dynamic> json) {
    return Habito(
      id: json['id'] as String,
      titulo: json['titulo'] as String,
      descricao: json['descricao'] as String? ?? '',
      categoria: json['categoria'] as String? ?? 'Geral',
      diasConcluidos:
          Set<String>.from(json['diasConcluidos'] as List? ?? []),
    );
  }
}
