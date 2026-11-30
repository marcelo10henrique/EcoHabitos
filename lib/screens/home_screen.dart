import 'package:flutter/material.dart';
import '../models/habito.dart';
import '../services/armazenamento.dart';
import '../widgets/habito_card.dart';
import 'estatisticas_screen.dart';
import 'dicas_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final Armazenamento _armazenamento = Armazenamento();
  final List<Habito> _habitos = [];
  bool _carregando = true;

  @override
  void initState() {
    super.initState();
    _carregar();
  }

  Future<void> _carregar() async {
    // Recuperamos os hábitos salvos antes de mostrar a lista na tela.
    final salvos = await _armazenamento.carregarHabitos();
    if (!mounted) return;
    setState(() {
      _habitos
        ..clear()
        ..addAll(salvos);
      _carregando = false;
    });
  }

  Future<void> _salvar() async {
    await _armazenamento.salvarHabitos(_habitos);
  }

  Future<void> _abrirFormulario() async {
    final tituloController = TextEditingController();
    final descricaoController = TextEditingController();
    String categoria = 'Geral';

    final novoHabito = await showDialog<Habito>(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (context, atualizarDialogo) => AlertDialog(
          title: const Text('Novo hábito'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: tituloController,
                  decoration: const InputDecoration(
                    labelText: 'Nome do hábito',
                    hintText: 'Ex.: Separar o lixo reciclável',
                  ),
                  textCapitalization: TextCapitalization.sentences,
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: descricaoController,
                  decoration: const InputDecoration(
                    labelText: 'Descrição (opcional)',
                  ),
                  textCapitalization: TextCapitalization.sentences,
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<String>(
                  value: categoria,
                  decoration: const InputDecoration(labelText: 'Categoria'),
                  items: ['Geral', 'Água', 'Energia', 'Reciclagem', 'Consumo']
                      .map((item) => DropdownMenuItem(
                            value: item,
                            child: Text(item),
                          ))
                      .toList(),
                  onChanged: (valor) {
                    if (valor != null) {
                      atualizarDialogo(() => categoria = valor);
                    }
                  },
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('Cancelar'),
            ),
            FilledButton(
              onPressed: () {
                final titulo = tituloController.text.trim();
                if (titulo.isEmpty) return;
                Navigator.pop(
                  dialogContext,
                  Habito(
                    id: DateTime.now().microsecondsSinceEpoch.toString(),
                    titulo: titulo,
                    descricao: descricaoController.text.trim(),
                    categoria: categoria,
                  ),
                );
              },
              child: const Text('Adicionar'),
            ),
          ],
        ),
      ),
    );

    tituloController.dispose();
    descricaoController.dispose();

    if (novoHabito != null) {
      setState(() => _habitos.add(novoHabito));
      await _salvar();
    }
  }

  Future<void> _alternar(Habito habito) async {
    setState(habito.alternarConclusaoHoje);
    await _salvar();
  }

  Future<void> _remover(Habito habito) async {
    setState(() => _habitos.removeWhere((item) => item.id == habito.id));
    await _salvar();
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Hábito removido.')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final concluidos = _habitos.where((h) => h.concluidoHoje()).length;

    return Scaffold(
      appBar: AppBar(
        title: const Row(
          children: [
            Icon(Icons.eco, color: Color(0xFF2E7D32)),
            SizedBox(width: 8),
            Text('EcoHábitos', style: TextStyle(fontWeight: FontWeight.bold)),
          ],
        ),
        actions: [
          IconButton(
            tooltip: 'Dicas sustentáveis',
            onPressed: () => Navigator.push(context,
                MaterialPageRoute(builder: (_) => const DicasScreen())),
            icon: const Icon(Icons.lightbulb_outline),
          ),
          IconButton(
            tooltip: 'Estatísticas',
            onPressed: () => Navigator.push(context,
                MaterialPageRoute(builder: (_) => EstatisticasScreen(habitos: _habitos))),
            icon: const Icon(Icons.bar_chart),
          ),
        ],
      ),
      body: _carregando
          ? const Center(child: CircularProgressIndicator())
          : RefreshIndicator(
              onRefresh: _carregar,
              child: ListView(
                padding: const EdgeInsets.all(20),
                children: [
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFF2E7D32), Color(0xFF66A765)],
                      ),
                      borderRadius: BorderRadius.circular(22),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('Pequenas atitudes, grandes mudanças!',
                            style: TextStyle(
                                color: Colors.white,
                                fontSize: 19,
                                fontWeight: FontWeight.bold)),
                        const SizedBox(height: 10),
                        Text(
                          '$concluidos de ${_habitos.length} hábitos concluídos hoje',
                          style: const TextStyle(color: Colors.white),
                        ),
                        const SizedBox(height: 12),
                        LinearProgressIndicator(
                          value: _habitos.isEmpty ? 0 : concluidos / _habitos.length,
                          backgroundColor: Colors.white30,
                          color: Colors.white,
                          minHeight: 8,
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Meus hábitos',
                          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                      Text('${_habitos.length} cadastrados',
                          style: TextStyle(color: Colors.grey.shade600)),
                    ],
                  ),
                  const SizedBox(height: 14),
                  if (_habitos.isEmpty)
                    Container(
                      padding: const EdgeInsets.all(24),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(18),
                      ),
                      child: const Column(
                        children: [
                          Icon(Icons.spa_outlined, size: 48, color: Color(0xFF66A765)),
                          SizedBox(height: 10),
                          Text('Sua lista está vazia',
                              style: TextStyle(fontWeight: FontWeight.bold)),
                          Text('Adicione seu primeiro hábito sustentável!'),
                        ],
                      ),
                    )
                  else
                    ..._habitos.map((habito) => HabitoCard(
                          habito: habito,
                          aoAlterar: () => _alternar(habito),
                          aoRemover: () => _remover(habito),
                        )),
                  const SizedBox(height: 80),
                ],
              ),
            ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _abrirFormulario,
        backgroundColor: const Color(0xFF2E7D32),
        foregroundColor: Colors.white,
        icon: const Icon(Icons.add),
        label: const Text('Novo hábito'),
      ),
    );
  }
}
