import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'classes/produto.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Cadastro de Produto',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF2E7D32)),
      ),
      home: const ProdutoPage(),
    );
  }
}

class ProdutoPage extends StatefulWidget {
  const ProdutoPage({super.key});

  @override
  State<ProdutoPage> createState() => _ProdutoPageState();
}

class _ProdutoPageState extends State<ProdutoPage> {
  final TextEditingController _nomeCtrl = TextEditingController();
  final TextEditingController _precoCtrl = TextEditingController();

  Produto? _produto;
  String? _erro;

  @override
  void dispose() {
    _nomeCtrl.dispose();
    _precoCtrl.dispose();
    super.dispose();
  }

  void _cadastrar() {
    FocusScope.of(context).unfocus();

    final nome = _nomeCtrl.text.trim();
    final precoTexto = _precoCtrl.text.trim().replaceAll(',', '.');
    final preco = double.tryParse(precoTexto);

    // Validações
    if (nome.isEmpty) {
      setState(() {
        _erro = 'Digite o nome do produto.';
        _produto = null;
      });
      return;
    }

    if (preco == null || preco <= 0) {
      setState(() {
        _erro = 'Digite um preço válido maior que zero.';
        _produto = null;
      });
      return;
    }

    // Instancia Produto usando Named Parameters
    final novoProduto = Produto(nome: nome, preco: preco);

    setState(() {
      _produto = novoProduto;
      _erro = null;
    });
  }

  void _limpar() {
    _nomeCtrl.clear();
    _precoCtrl.clear();
    setState(() {
      _produto = null;
      _erro = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: cs.surface,
      appBar: AppBar(
        backgroundColor: cs.primary,
        foregroundColor: cs.onPrimary,
        centerTitle: true,
        title: const Text(
          'Cadastro de Produto',
          style: TextStyle(fontWeight: FontWeight.w600),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Formulário ──
            Text(
              'Dados do produto',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: cs.onSurface,
              ),
            ),
            const SizedBox(height: 14),

            // Campo nome
            TextField(
              controller: _nomeCtrl,
              textCapitalization: TextCapitalization.words,
              decoration: InputDecoration(
                labelText: 'Nome do produto',
                hintText: 'Ex: Celular, Notebook...',
                prefixIcon: const Icon(Icons.inventory_2_outlined),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onSubmitted: (_) => FocusScope.of(context).nextFocus(),
            ),

            const SizedBox(height: 14),

            // Campo preço
            TextField(
              controller: _precoCtrl,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              inputFormatters: [
                FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]')),
              ],
              decoration: InputDecoration(
                labelText: 'Preço',
                hintText: 'Ex: 1200.00',
                prefixText: 'R\$  ',
                prefixIcon: const Icon(Icons.attach_money_rounded),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onSubmitted: (_) => _cadastrar(),
            ),

            const SizedBox(height: 20),

            // Botões
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: _limpar,
                    icon: const Icon(Icons.delete_outline),
                    label: const Text('Limpar'),
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 13),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  flex: 2,
                  child: FilledButton.icon(
                    onPressed: _cadastrar,
                    icon: const Icon(Icons.check_rounded),
                    label: const Text('Cadastrar'),
                    style: FilledButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 13),
                      textStyle: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 28),

            // ── Erro ──
            if (_erro != null) _MensagemFeedback(texto: _erro!, sucesso: false),

            // ── Card do produto cadastrado ──
            if (_produto != null) ...[
              Text(
                'Produto cadastrado',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: cs.onSurface,
                ),
              ),
              const SizedBox(height: 12),
              _CardProduto(produto: _produto!, cs: cs),
              const SizedBox(height: 14),
              // saída do print() original
              _TerminalOutput(texto: _produto!.exibirProduto()),
            ],
          ],
        ),
      ),
    );
  }
}

class _CardProduto extends StatelessWidget {
  final Produto produto;
  final ColorScheme cs;

  const _CardProduto({required this.produto, required this.cs});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: cs.primaryContainer,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: cs.primary.withOpacity(0.2)),
      ),
      child: Row(
        children: [
          Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              color: cs.primary,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              Icons.inventory_2_rounded,
              color: cs.onPrimary,
              size: 26,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  produto.nome!,
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w700,
                    color: cs.onPrimaryContainer,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'R\$ ${produto.preco!.toStringAsFixed(2)}',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w500,
                    color: cs.primary,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// Simula o print() do exercício original
class _TerminalOutput extends StatelessWidget {
  final String texto;
  const _TerminalOutput({required this.texto});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: const Color(0xFF1E1E2E),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        children: [
          const Text(
            '▶ ',
            style: TextStyle(
              color: Color(0xFFA6E3A1),
              fontFamily: 'monospace',
              fontSize: 13,
            ),
          ),
          Expanded(
            child: Text(
              texto,
              style: const TextStyle(
                color: Color(0xFFCDD6F4),
                fontFamily: 'monospace',
                fontSize: 13,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _MensagemFeedback extends StatelessWidget {
  final String texto;
  final bool sucesso;
  const _MensagemFeedback({required this.texto, required this.sucesso});

  @override
  Widget build(BuildContext context) {
    final color = sucesso ? Colors.green : Colors.red;
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color.shade50,
        border: Border.all(color: color.shade200),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        children: [
          Icon(
            sucesso ? Icons.check_circle_outline : Icons.error_outline,
            color: color.shade600,
            size: 18,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              texto,
              style: TextStyle(
                color: color.shade800,
                fontSize: 13,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
