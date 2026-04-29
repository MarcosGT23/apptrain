import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:intl/intl.dart';
import '../../../core/widgets/bouncy_tap.dart';
import 'nutrition_controller.dart';
import '../widgets/add_food_dialog.dart';

class NutritionScreen extends ConsumerStatefulWidget {
  const NutritionScreen({Key? key}) : super(key: key);

  @override
  ConsumerState<NutritionScreen> createState() => _NutritionScreenState();
}

class _NutritionScreenState extends ConsumerState<NutritionScreen> {
  DateTime _fechaSeleccionada = DateTime.now();

  void _mostrarDialogoAgregar() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => AddFoodDialog(fechaSeleccionada: _fechaSeleccionada),
    );
  }

  // Genera los días de la semana actual (Lunes a Domingo)
  List<DateTime> _obtenerDiasDeLaSemana() {
    DateTime hoy = DateTime.now();
    int diasParaLunes = hoy.weekday - 1;
    DateTime lunes = hoy.subtract(Duration(days: diasParaLunes));
    return List.generate(7, (index) => lunes.add(Duration(days: index)));
  }

  @override
  Widget build(BuildContext context) {
    final comidasAsync = ref.watch(comidasHoyProvider(_fechaSeleccionada));
    final diasSemana = _obtenerDiasDeLaSemana();

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text('Registro Diario', style: TextStyle(color: Color(0xFF0F172A), fontWeight: FontWeight.bold)),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(80),
          child: _buildSelectorDeDias(diasSemana),
        ),
      ),
      body: comidasAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, stack) => Center(child: Text('Error: $err')),
        data: (comidas) {
          if (comidas.isEmpty) return _buildEmptyState();
          return ListView.builder(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 120),
            itemCount: comidas.length,
            itemBuilder: (context, index) => _buildFoodCard(comidas[index], index),
          );
        },
      ),
      floatingActionButton: Padding(
        padding: const EdgeInsets.only(bottom: 90.0),
        child: Container(
          height: 64,
          width: 64,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: const Color(0xFFE63946), // Rojo
            boxShadow: [
              BoxShadow(
                color: const Color(0xFFE63946).withOpacity(0.4),
                blurRadius: 16,
                offset: const Offset(0, 8),
              )
            ],
          ),
          child: FloatingActionButton(
            onPressed: _mostrarDialogoAgregar,
            backgroundColor: Colors.transparent,
            elevation: 0,
            child: const Icon(Icons.add, color: Colors.white, size: 32),
          ),
        ),
      ),
    );
  }

  Widget _buildSelectorDeDias(List<DateTime> dias) {
    return Container(
      height: 80,
      padding: const EdgeInsets.symmetric(vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(bottom: BorderSide(color: Colors.grey.shade200)),
      ),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: dias.length,
        itemBuilder: (context, index) {
          final dia = dias[index];
          final esHoy = DateUtils.isSameDay(dia, DateTime.now());
          final esSeleccionado = DateUtils.isSameDay(dia, _fechaSeleccionada);
          final nombreDia = DateFormat('E', 'es').format(dia).toUpperCase(); 

          return BouncyTap(
            onTap: () => setState(() => _fechaSeleccionada = dia),
            child: Container(
              width: 60,
              margin: const EdgeInsets.symmetric(horizontal: 8),
              decoration: BoxDecoration(
                color: esSeleccionado ? const Color(0xFFE63946) : Colors.transparent,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: esSeleccionado ? const Color(0xFFE63946) : Colors.grey.shade300,
                ),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    nombreDia,
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: esSeleccionado ? Colors.white : Colors.grey.shade500,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${dia.day}',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: esSeleccionado ? Colors.white : const Color(0xFF0F172A),
                    ),
                  ),
                  if (esHoy && !esSeleccionado)
                    Container(margin: const EdgeInsets.only(top: 4), width: 4, height: 4, decoration: const BoxDecoration(color: Color(0xFFE63946), shape: BoxShape.circle)),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.no_meals, size: 64, color: Colors.grey.shade300),
          const SizedBox(height: 16),
          const Text(
            'Aún no has registrado alimentos hoy.',
            style: TextStyle(color: Colors.grey),
          ),
        ],
      ),
    );
  }

  Widget _buildFoodCard(comida, int index) {
    // Asignar un emoji basado en el tipo o nombre
    String emoji = "🍽️"; 
    if (comida.nombreAlimento.toLowerCase().contains("pollo")) emoji = "🍗";
    if (comida.nombreAlimento.toLowerCase().contains("huevo")) emoji = "🍳";
    if (comida.nombreAlimento.toLowerCase().contains("arroz")) emoji = "🍚";
    if (comida.tipoComida?.toLowerCase() == "desayuno") emoji = "🥐";

    return Dismissible(
      key: ValueKey(comida.id),
      direction: DismissDirection.endToStart,
      onDismissed: (direction) {
        ref.read(nutritionControllerProvider).borrarAlimento(comida.id);
        
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: const Text('Alimento eliminado', style: TextStyle(color: Colors.white)),
            behavior: SnackBarBehavior.floating,
            backgroundColor: const Color(0xFFE63946), // Accent rojo de nuestro tema
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          ),
        );
      },
      background: Container(
        margin: const EdgeInsets.only(bottom: 12),
        decoration: BoxDecoration(
          color: const Color(0xFFE63946), // Nuevo Rojo Primary
          borderRadius: BorderRadius.circular(20),
        ),
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: const Icon(Icons.delete_outline, color: Colors.white, size: 28),
      ),
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Colors.grey.shade200),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.03),
              blurRadius: 10,
              offset: const Offset(0, 4),
            )
          ],
        ),
        child: ListTile(
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          leading: Container(
            width: 50,
            height: 50,
            decoration: const BoxDecoration(
              color: Color(0xFFECFDF5), // Fondo verde claro
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Text(emoji, style: const TextStyle(fontSize: 24)),
            ),
          ),
          title: Text(
            comida.nombreAlimento,
            style: const TextStyle(
              fontWeight: FontWeight.w700,
              fontSize: 17, // Tamaño exacto de fuente iOS
              color: Color(0xFF0F172A),
            ),
          ),
          subtitle: Padding(
            padding: const EdgeInsets.only(top: 4.0),
            child: Text(
              '${comida.tipoComida ?? ''} • ${comida.proteinasG ?? 0}g proteína',
              style: const TextStyle(color: Color(0xFF64748B), fontSize: 14),
            ),
          ),
          trailing: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                '${comida.calorias}',
                style: const TextStyle(
                  fontWeight: FontWeight.bold, 
                  fontSize: 17,
                  color: Color(0xFF0F172A),
                ),
              ),
              const Text(
                'kcal',
                style: TextStyle(fontSize: 13, color: Color(0xFF8E8E93)),
              ),
            ],
          ),
        ),
      ),
    )
    .animate()
    .fade(duration: 300.ms, delay: (50 * index).ms)
    .slideX(begin: 0.1, curve: Curves.easeOutQuad);
  }
}
