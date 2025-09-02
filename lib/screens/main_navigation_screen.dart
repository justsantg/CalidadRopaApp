import 'package:flutter/material.dart';
import '../services/material_service.dart';
import 'home_screen.dart';
import 'scan_screen.dart';
import 'add_material_screen.dart';
import 'history_screen.dart';
import 'settings_screen.dart';

class MainNavigationScreen extends StatefulWidget {
  const MainNavigationScreen({super.key});

  @override
  _MainNavigationScreenState createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  final MaterialService _materialService = MaterialService();
  int _selectedIndex = 0;

  late final List<Widget> _screens;

  @override
  void initState() {
    super.initState();
    _screens = [
      HomeScreen(materialService: _materialService),
      ScanScreen(materialService: _materialService),
      AddMaterialScreen(materialService: _materialService),
      HistoryScreen(materialService: _materialService),
      SettingsScreen(materialService: _materialService),
    ];

    // ELIMINADO: La navegación no debe manejarse desde el servicio
    // _materialService.navigationStream.listen((index) {
    //   if (mounted) {
    //     setState(() {
    //       _selectedIndex = index;
    //     });
    //   }
    // });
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
        selectedItemColor: Colors.blue, // Color para el ítem seleccionado
        unselectedItemColor: Colors.grey, // Color para los ítems no seleccionados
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