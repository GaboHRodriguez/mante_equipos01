import 'package:flutter/material.dart';
import 'injection_container.dart' as di;
import 'src/presentation/screens/equipos_screen.dart';

void main() async {
  // Aseguramos que los bindings de Flutter estén inicializados antes de correr código asíncrono.
  WidgetsFlutterBinding.ensureInitialized();
  // Inicializamos nuestro contenedor de dependencias.
  await di.init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Gestión de Mantenimiento',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepOrange),
        useMaterial3: true,
      ),
      home: const EquiposScreen(),
    );
  }
}
