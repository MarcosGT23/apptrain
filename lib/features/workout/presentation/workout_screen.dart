import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:intl/intl.dart';
import '../../../core/widgets/bouncy_tap.dart';
import 'workout_controller.dart';
import '../widgets/add_workout_dialog.dart';
import '../../../core/database/app_database.dart';

class WorkoutScreen extends ConsumerStatefulWidget {
  const WorkoutScreen({Key? key}) : super(key: key);

  @override
  ConsumerState<WorkoutScreen> createState() => _WorkoutScreenState();
}

class _WorkoutScreenState extends ConsumerState<WorkoutScreen> {
  DateTime _fechaSeleccionada = DateTime.now();

  void _mostrarDialogoAgregar() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => AddWorkoutDialog(fechaSeleccionada: _fechaSeleccionada),
    );
  }

  void _procesarArchivoCSV() async {
    try {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Leyendo archivo...')));
      await ref.read(workoutControllerProvider).importarRutinasCSV();
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('¡Importado con éxito!'), backgroundColor: Colors.green));
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(e.toString()), backgroundColor: Colors.red));
      }
    }
  }

  List<DateTime> _obtenerDiasDeLaSemana() {
    DateTime hoy = DateTime.now();
    int diasParaLunes = hoy.weekday - 1;
    DateTime lunes = hoy.subtract(Duration(days: diasParaLunes));
    return List.generate(7, (index) => lunes.add(Duration(days: index)));
  }

  @override
  Widget build(BuildContext context) {
    final rutinasAsync = ref.watch(rutinasDiaProvider(_fechaSeleccionada));
    final diasSemana = _obtenerDiasDeLaSemana();

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text('Entrenamientos', style: TextStyle(color: Color(0xFF0F172A), fontWeight: FontWeight.bold)),
        actions: [
          IconButton(
            tooltip: 'Importar CSV',
            icon: const Icon(Icons.upload_file, color: Color(0xFFE63946)),
            onPressed: _procesarArchivoCSV,
          )
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(80),
          child: _buildSelectorDeDias(diasSemana),
        ),
      ),
      body: rutinasAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, stack) => Center(child: Text('Error: $err')),
        data: (rutinas) {
          if (rutinas.isEmpty) return _buildEmptyState();
          return ListView.builder(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 120),
            itemCount: rutinas.length,
            itemBuilder: (context, index) => _buildRoutineCard(rutinas[index], index),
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
            color: const Color(0xFFE63946), // Rojo primario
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
      decoration: BoxDecoration(color: Colors.white, border: Border(bottom: BorderSide(color: Colors.grey.shade200))),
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
                border: Border.all(color: esSeleccionado ? const Color(0xFFE63946) : Colors.grey.shade300),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(nombreDia, style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: esSeleccionado ? Colors.white : Colors.grey.shade500)),
                  const SizedBox(height: 4),
                  Text('${dia.day}', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: esSeleccionado ? Colors.white : const Color(0xFF0F172A))),
                  if (esHoy && !esSeleccionado)
                    Container(margin: const EdgeInsets.only(top: 4), width: 4, height: 4, decoration: const BoxDecoration(color: Color(0xFFE63946), shape: BoxShape.circle))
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
          Icon(Icons.fitness_center, size: 64, color: Colors.grey.shade300),
          const SizedBox(height: 16),
          const Text('Día de descanso o falta registro.', style: TextStyle(color: Colors.grey)),
        ],
      ),
    );
  }

  Widget _buildRoutineCard(RutinasCompletada rutina, int index) {
    final isCompleted = rutina.completado;

    // Asignar un emoji basado en texto (puedes expandir esta lógica)
    String emoji = "💪"; 
    if (rutina.ejercicio.toLowerCase().contains("dominada")) emoji = "🦍";
    if (rutina.ejercicio.toLowerCase().contains("flexion")) emoji = "🔥";
    if (rutina.ejercicio.toLowerCase().contains("pierna")) emoji = "🦵";

    return Dismissible(
      key: ValueKey(rutina.id), 
      direction: DismissDirection.endToStart, 
      onDismissed: (direction) {
        ref.read(workoutControllerProvider).borrarRutina(rutina.id);
        
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: const Text('Entrenamiento eliminado', style: TextStyle(color: Colors.white)),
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
              color: Color(0xFFFFF1F2), // Fondo rojo claro
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Text(emoji, style: const TextStyle(fontSize: 24)),
            ),
          ),
          title: Text(
            rutina.ejercicio,
            style: TextStyle(
              fontWeight: FontWeight.w700,
              fontSize: 17, 
              decoration: isCompleted ? TextDecoration.lineThrough : null,
              color: isCompleted ? const Color(0xFF8E8E93) : const Color(0xFF0F172A),
            ),
          ),
          subtitle: Padding(
            padding: const EdgeInsets.only(top: 4.0),
            child: Text(
              '${rutina.series}x${rutina.repeticiones} • Tempo: ${rutina.tempo ?? '-'}',
              style: const TextStyle(color: Color(0xFF8E8E93), fontSize: 14),
            ),
          ),
          trailing: isCompleted
              ? const Icon(Icons.check_circle, color: Color(0xFF2A9D8F), size: 28) // Verde
              : GestureDetector(
                  onTap: () => ref.read(workoutControllerProvider).actualizarEstado(rutina.id, true),
                  child: Container(
                    width: 28,
                    height: 28,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: const Color(0xFFE2E8F0), width: 2),
                    ),
                  ),
                ),
        ),
      ),
    )
    .animate()
    .fade(duration: 300.ms, delay: (50 * index).ms)
    .slideX(begin: 0.1, curve: Curves.easeOutQuad);
  }
}
