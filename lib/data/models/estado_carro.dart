class EstadoCarro {
  final double x; // Posição X do Joystick (-1.0 a 1.0)
  final double y; // Posição Y do Joystick (-1.0 a 1.0)
  final bool luzLigada;
  final bool turboLigado;
  final bool modoFurtivo; // Stealth

  EstadoCarro({
    this.x = 0.0,
    this.y = 0.0,
    this.luzLigada = false,
    this.turboLigado = false,
    this.modoFurtivo = false,
  });

  // Converte o objeto para Map para salvar no Firebase
  Map<String, dynamic> toMap() {
    return {
      'x': x,
      'y': y,
      'luz_ligada': luzLigada,
      'turbo_ligado': turboLigado,
      'modo_furtivo': modoFurtivo,
      'ultima_atualizacao': DateTime.now().millisecondsSinceEpoch,
    };
  }

  // Cria o objeto a partir do Firebase (caso precisemos ler o estado)
  factory EstadoCarro.fromMap(Map<String, dynamic> map) {
    return EstadoCarro(
      x: (map['x'] ?? 0.0).toDouble(),
      y: (map['y'] ?? 0.0).toDouble(),
      luzLigada: map['luz_ligada'] ?? false,
      turboLigado: map['turbo_ligado'] ?? false,
      modoFurtivo: map['modo_furtivo'] ?? false,
    );
  }

  // Método auxiliar para criar uma cópia do estado com apenas alguns campos alterados
  EstadoCarro copyWith({
    double? x,
    double? y,
    bool? luzLigada,
    bool? turboLigado,
    bool? modoFurtivo,
  }) {
    return EstadoCarro(
      x: x ?? this.x,
      y: y ?? this.y,
      luzLigada: luzLigada ?? this.luzLigada,
      turboLigado: turboLigado ?? this.turboLigado,
      modoFurtivo: modoFurtivo ?? this.modoFurtivo,
    );
  }
}