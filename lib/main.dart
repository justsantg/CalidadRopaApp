import 'package:flutter/material.dart';
import 'package:calidad_ropa_app/services/material_service.dart';
import 'package:calidad_ropa_app/screens/home_screen.dart';
import 'package:calidad_ropa_app/screens/scan_screen.dart';
import 'package:calidad_ropa_app/screens/add_material_screen.dart';
import 'package:calidad_ropa_app/screens/history_screen.dart';
import 'package:calidad_ropa_app/screens/settings_screen.dart';

void main() {
  runApp(const CalidadRopaApp());
}

class CalidadRopaApp extends StatelessWidget {
  const CalidadRopaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Detector de Calidad de Ropa',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      home: const MainNavigationScreen(),
    );
  }
}

class MainNavigationScreen extends StatefulWidget {
  const MainNavigationScreen({super.key});

  @override
  _MainNavigationScreenState createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  final MaterialService _materialService = MaterialService();
  int _selectedIndex = 0;

  final List<Widget> _screens = [];

  @override
  void initState() {
    super.initState();
    // Inicializar screens después de que el servicio esté listo
    _screens.addAll([
      HomeScreen(materialService: _materialService),
      ScanScreen(materialService: _materialService),
      AddMaterialScreen(materialService: _materialService),
      HistoryScreen(materialService: _materialService),
      SettingsScreen(materialService: _materialService),
    ]);

    // Escuchar cambios de navegación
    _materialService.navigationStream.listen((index) {
      setState(() {
        _selectedIndex = index;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Inicio',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.scanner),
            label: 'Escanear',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.add_circle),
            label: 'Agregar',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.history),
            label: 'Historial',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: 'Configuración',
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _materialService.dispose();
    super.dispose();
  }
}