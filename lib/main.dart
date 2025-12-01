import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:provider/provider.dart'; // Necessário adicionar no pubspec.yaml
import 'firebase_options.dart';

// Imports baseados na sua estrutura de pastas
import 'data/repositories/controle_repository.dart';
import 'view/viewmodels/controle_viewmodel.dart';
import 'view/screens/tela_controle.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Inicializa o Firebase
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // O MultiProvider é o "pai" de todos, ele cria e fornece o ViewModel
    return MultiProvider(
      providers: [
        // Aqui fazemos a Injeção de Dependência:
        // 1. Instanciamos o Repository
        // 2. Passamos ele para o ViewModel
        ChangeNotifierProvider(
          create: (_) => ControleViewModel(
            repository: ControleRepository(),
          ),
        ),
      ],
      child: MaterialApp(
        title: 'Controle Carro',
        debugShowCheckedModeBanner: false,
        // Configurando um tema escuro padrão para combinar com sua tela
        theme: ThemeData(
          brightness: Brightness.dark,
          primaryColor: Colors.grey[900],
          useMaterial3: true,
        ),
        // Definimos a TelaControle como a tela inicial
        home: const TelaControle(),
      ),
    );
  }
}