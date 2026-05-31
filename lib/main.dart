import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'firebase_options.dart';
import 'package:provider/provider.dart';
import 'providers/carrito_provider.dart';
import 'providers/auth_provider.dart'; // Nuevo Provider
import 'screens/main_hub.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()), // Control de sesión persistente
        ChangeNotifierProvider(create: (_) => CarritoProvider()),
      ],
      child: MaterialApp(
        title: 'Eventos Poplas',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          scaffoldBackgroundColor: Colors.white,
          primaryColor: const Color(0xFF673AB7),
          colorScheme: ColorScheme.fromSeed(
            seedColor: const Color(0xFF673AB7),
            primary: const Color(0xFF673AB7),
            secondary: const Color(0xFFE91E63),
          ),
          useMaterial3: true,
        ),
        home: const MainHub(),
      ),
    );
  }
}