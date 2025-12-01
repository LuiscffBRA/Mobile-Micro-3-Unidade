import 'dart:math';
import 'package:flutter/material.dart';

class JoystickCustomizado extends StatefulWidget {
  final Function(double x, double y) onJoystickChange;
  final double tamanhoBase;
  final double tamanhoKnob;

  const JoystickCustomizado({
    super.key,
    required this.onJoystickChange,
    this.tamanhoBase = 200,
    this.tamanhoKnob = 80,
  });

  @override
  State<JoystickCustomizado> createState() => _JoystickCustomizadoState();
}

class _JoystickCustomizadoState extends State<JoystickCustomizado> {
  Offset _posicaoKnob = Offset.zero;

  @override
  Widget build(BuildContext context) {
    // Calcula o raio máximo que o botão pode se mover
    double raioMaximo = (widget.tamanhoBase / 2) - (widget.tamanhoKnob / 2);

    return Center(
      child: SizedBox(
        width: widget.tamanhoBase,
        height: widget.tamanhoBase,
        child: Stack(
          alignment: Alignment.center,
          children: [
            // 1. A Base do Joystick (Círculo Fixo)
            Container(
              width: widget.tamanhoBase,
              height: widget.tamanhoBase,
              decoration: BoxDecoration(
                color: Colors.white10,
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white24, width: 2),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black45,
                    blurRadius: 10,
                    spreadRadius: 1,
                  ),
                ],
              ),
            ),

            // 2. O Knob (Botão Móvel) com Detector de Gestos
            GestureDetector(
              onPanStart: (details) => _atualizarPosicao(details.localPosition, raioMaximo),
              onPanUpdate: (details) => _atualizarPosicao(details.localPosition, raioMaximo),
              onPanEnd: (details) {
                // Ao soltar, volta para o centro (0,0) automaticamente
                setState(() {
                  _posicaoKnob = Offset.zero;
                });
                widget.onJoystickChange(0.0, 0.0);
              },
              child: Transform.translate(
                offset: _posicaoKnob,
                child: Container(
                  width: widget.tamanhoKnob,
                  height: widget.tamanhoKnob,
                  decoration: BoxDecoration(
                    color: Colors.blueAccent,
                    shape: BoxShape.circle,
                    gradient: const RadialGradient(
                      colors: [Colors.lightBlueAccent, Colors.blueAccent],
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.blueAccent.withOpacity(0.4),
                        blurRadius: 10,
                        spreadRadius: 2,
                      ),
                    ],
                  ),
                  child: const Icon(Icons.drag_indicator, color: Colors.white, size: 30),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _atualizarPosicao(Offset localPosition, double raioMaximo) {
    // O localPosition é relativo ao canto superior esquerdo do Stack.
    // Converter para coordenadas onde (0,0) é o centro.
    double dx = localPosition.dx - (widget.tamanhoBase / 2);
    double dy = localPosition.dy - (widget.tamanhoBase / 2);

    // Calcular a distância do centro (Teorema de Pitágoras)
    double distancia = sqrt(dx * dx + dy * dy);

    // Se arrastar para fora do círculo limite, prende o botão na borda
    if (distancia > raioMaximo) {
      double angulo = atan2(dy, dx);
      dx = cos(angulo) * raioMaximo;
      dy = sin(angulo) * raioMaximo;
    }

    setState(() {
      _posicaoKnob = Offset(dx, dy);
    });

    // Normalizar valores para enviar (de -1.0 a 1.0)
    // X: -1 (Esquerda) a 1 (Direita)
    // Y: -1 (Cima/Frente) a 1 (Baixo/Trás)
    double xNormalizado = dx / raioMaximo;
    double yNormalizado = dy / raioMaximo;

    // Clamp para garantir que nunca passe de 1.0 ou -1.0 devido a arredondamentos
    xNormalizado = xNormalizado.clamp(-1.0, 1.0);
    yNormalizado = yNormalizado.clamp(-1.0, 1.0);

    // Chama a função passada pela tela pai
    widget.onJoystickChange(xNormalizado, yNormalizado);
  }
}