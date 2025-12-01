import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/estado_carro.dart';

class ControleRepository {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Nome da coleção e do documento no Firebase
  // Usaremos um ID fixo 'carro_principal' pois estamos controlando um único carro
  final String _colecao = 'controles_carro';
  final String _docId = 'carro_principal';

  // Atualiza o estado completo no Firestore
  Future<void> atualizarEstado(EstadoCarro estado) async {
    try {
      // Usamos set com merge: true para criar o documento se não existir
      // ou atualizar apenas os campos enviados se já existir.
      await _firestore
          .collection(_colecao)
          .doc(_docId)
          .set(estado.toMap(), SetOptions(merge: true));
    } catch (e) {
      print('Erro ao atualizar controle do carro: $e');
      rethrow; // Repassa o erro para ser tratado na camada acima se necessário
    }
  }
}