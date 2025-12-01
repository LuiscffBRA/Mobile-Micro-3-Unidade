import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
// Imports relativos
import '../viewmodels/controle_viewmodel.dart';
import '../widgets/joystick_customizado.dart'; // <--- Importante: Importe o widget

class TelaControle extends StatelessWidget {
  const TelaControle({super.key});

  @override
  Widget build(BuildContext context) {
    // Acesso ao ViewModel para ler dados (apenas leitura aqui)
    final viewModel = context.watch<ControleViewModel>();

    return Scaffold(
      backgroundColor: Colors.grey[900],
      appBar: AppBar(
        title: const Text('Comando do Carro'),
        centerTitle: true,
        backgroundColor: Colors.grey[850],
        foregroundColor: Colors.white,
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          // 1. Painel de Status e Botões
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _BotaoPersonalizado(
                icone: Icons.lightbulb,
                rotulo: "Luz",
                ativo: viewModel.estado.luzLigada,
                corAtivo: Colors.yellowAccent,
                onPressed: () => context.read<ControleViewModel>().alternarLuz(),
              ),
              _BotaoPersonalizado(
                icone: Icons.flash_on,
                rotulo: "Turbo",
                ativo: viewModel.estado.turboLigado,
                corAtivo: Colors.redAccent,
                onPressed: () => context.read<ControleViewModel>().alternarTurbo(),
              ),
              _BotaoPersonalizado(
                icone: Icons.visibility_off,
                rotulo: "Furtivo",
                ativo: viewModel.estado.modoFurtivo,
                corAtivo: Colors.blueAccent,
                onPressed: () => context.read<ControleViewModel>().alternarFurtivo(),
              ),
            ],
          ),

          // 2. O Joystick (SUBSTITUÍDO AQUI)
          Column(
            children: [
              const Text(
                "Direção & Velocidade",
                style: TextStyle(color: Colors.white54, letterSpacing: 1.2),
              ),
              const SizedBox(height: 20),
              JoystickCustomizado(
                tamanhoBase: 240,
                tamanhoKnob: 90,
                onJoystickChange: (x, y) {
                  // Envia os dados para o ViewModel
                  // X e Y variam de -1.0 a 1.0
                  context.read<ControleViewModel>().atualizarJoystick(x, y);
                },
              ),
            ],
          ),

          // 3. Debug de Dados (Para ver os valores mudando na tela)
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            decoration: BoxDecoration(
              color: Colors.black38,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              "X: ${viewModel.estado.x.toStringAsFixed(2)}  |  Y: ${viewModel.estado.y.toStringAsFixed(2)}",
              style: const TextStyle(
                color: Colors.greenAccent,
                fontFamily: 'monospace',
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// Widget auxiliar dos botões (Mantido igual)
class _BotaoPersonalizado extends StatelessWidget {
  final IconData icone;
  final String rotulo;
  final bool ativo;
  final Color corAtivo;
  final VoidCallback onPressed;

  const _BotaoPersonalizado({
    required this.icone,
    required this.rotulo,
    required this.ativo,
    required this.corAtivo,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        GestureDetector(
          onTap: onPressed,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            height: 70,
            width: 70,
            decoration: BoxDecoration(
              color: ativo ? corAtivo.withOpacity(0.2) : Colors.black26,
              shape: BoxShape.circle,
              border: Border.all(
                color: ativo ? corAtivo : Colors.grey.withOpacity(0.3),
                width: ativo ? 3 : 2,
              ),
              boxShadow: ativo
                  ? [
                BoxShadow(
                  color: corAtivo.withOpacity(0.4),
                  blurRadius: 15,
                  spreadRadius: 1,
                )
              ]
                  : [],
            ),
            child: Icon(
              icone,
              color: ativo ? corAtivo : Colors.grey,
              size: 32,
            ),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          rotulo,
          style: TextStyle(
            color: ativo ? corAtivo : Colors.grey,
            fontWeight: FontWeight.bold,
            fontSize: 12,
          ),
        ),
      ],
    );
  }
}