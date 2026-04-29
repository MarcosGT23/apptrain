import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class MainLayout extends StatelessWidget {
  final Widget child; // Aquí se inyectará el Dashboard, Rutinas o Alimentos

  const MainLayout({Key? key, required this.child}) : super(key: key);

  int _calculateSelectedIndex(BuildContext context) {
    final String location = GoRouterState.of(context).uri.toString();
    if (location.startsWith('/rutinas')) return 1;
    if (location.startsWith('/alimentos')) return 2;
    return 0; // Por defecto Dashboard
  }

  void _onItemTapped(int index, BuildContext context) {
    switch (index) {
      case 0:
        context.go('/dashboard');
        break;
      case 1:
        context.go('/rutinas');
        break;
      case 2:
        context.go('/alimentos');
        break;
    }
  }

  Widget _buildTabIcon(IconData icon, String label, int index, int currentIndex, BuildContext context) {
    final isSelected = index == currentIndex;
    return GestureDetector(
      onTap: () => _onItemTapped(index, context),
      behavior: HitTestBehavior.opaque,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            color: isSelected ? const Color(0xFFE63946) : const Color(0xFF94A3B8),
            size: 28,
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              color: isSelected ? const Color(0xFFE63946) : const Color(0xFF94A3B8),
              fontSize: 10,
              fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
            ),
          )
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final currentIndex = _calculateSelectedIndex(context);

    return Scaffold(
      extendBody: true, // Esto hace que el cuerpo pase por debajo de la barra
      body: child,
      bottomNavigationBar: ClipRRect(
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.85),
              border: Border(top: BorderSide(color: Colors.grey.shade200)),
            ),
            child: SafeArea(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _buildTabIcon(Icons.dashboard_rounded, 'Resumen', 0, currentIndex, context),
                    _buildTabIcon(Icons.fitness_center_rounded, 'Rutinas', 1, currentIndex, context),
                    _buildTabIcon(Icons.fastfood_rounded, 'Alimentos', 2, currentIndex, context),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
