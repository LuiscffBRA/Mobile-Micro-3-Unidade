import 'dart:async';
import 'package:flutter/foundation.dart';
import '../../data/models/estado_carro.dart';
import '../../data/repositories/controle_repository.dart';

class ControleViewModel extends ChangeNotifier {
  final ControleRepository _repository;

  EstadoCarro _estado = EstadoCarro();

  // Controle de frequência de envio (Throttle)
  DateTime _ultimaAtualizacao = DateTime.now();
  Timer? _timerEnvio;
  final int _intervaloEnvioMs = 200; // Máximo 1 envio a cada 200ms

  ControleViewModel({required ControleRepository repository})
      : _repository = repository;

  EstadoCarro get estado => _estado;

  // --- Ações dos Botões ---

  void alternarLuz() {
    _estado = _estado.copyWith(luzLigada: !_estado.luzLigada);
    notifyListeners();
    _enviarParaFirebase();
  }

  void alternarTurbo() {
    _estado = _estado.copyWith(turboLigado: !_estado.turboLigado);
    notifyListeners();
    _enviarParaFirebase();
  }

  void alternarFurtivo() {
    _estado = _estado.copyWith(modoFurtivo: !_estado.modoFurtivo);
    notifyListeners();
    _enviarParaFirebase();
  }

  // --- Ação do Joystick ---

  void atualizarJoystick(double x, double y) {
    _estado = _estado.copyWith(x: x, y: y);
    notifyListeners(); // Atualiza a tela imediatamente

    // Lógica para não "spamar" o Firebase
    final agora = DateTime.now();
    if (agora.difference(_ultimaAtualizacao).inMilliseconds > _intervaloEnvioMs) {
      _enviarParaFirebase();
      _ultimaAtualizacao = agora;
    } else {
      _timerEnvio?.cancel();
      _timerEnvio = Timer(Duration(milliseconds: _intervaloEnvioMs), () {
        _enviarParaFirebase();
        _ultimaAtualizacao = DateTime.now();
      });
    }
  }

  Future<void> _enviarParaFirebase() async {
    try {
      await _repository.atualizarEstado(_estado);
    } catch (e) {
      print("Erro ao enviar: $e");
    }
  }
}