import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../presentation/workout_controller.dart';

class AddWorkoutDialog extends ConsumerStatefulWidget {
  final DateTime fechaSeleccionada;

  const AddWorkoutDialog({Key? key, required this.fechaSeleccionada})
    : super(key: key);

  @override
  ConsumerState<AddWorkoutDialog> createState() => _AddWorkoutDialogState();
}

class _AddWorkoutDialogState extends ConsumerState<AddWorkoutDialog> {
  final _formKey = GlobalKey<FormState>();
  final _ejercicioCtrl = TextEditingController();
  final _seriesCtrl = TextEditingController();
  final _repeticionesCtrl = TextEditingController();
  final _tempoCtrl = TextEditingController();

  void _guardar() async {
    if (_formKey.currentState!.validate()) {
      final series = int.tryParse(_seriesCtrl.text) ?? 0;

      try {
        await ref
            .read(workoutControllerProvider)
            .registrarRutinaManual(
              ejercicio: _ejercicioCtrl.text,
              series: series,
              repeticiones: _repeticionesCtrl.text,
              tempo: _tempoCtrl.text,
              fecha: widget.fechaSeleccionada,
            );
        if (mounted) {
          Navigator.pop(context);
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Rutina guardada exitosamente'), backgroundColor: Colors.green),
          );
        }
      } catch (e) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Error al guardar: $e'), backgroundColor: Colors.red),
          );
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.of(context).viewInsets.bottom;

    final inputDecoration = InputDecoration(
      filled: true,
      fillColor: const Color(0xFFF1F5F9), // slate-100
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide.none,
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      labelStyle: const TextStyle(color: Color(0xFF64748B)),
    );

    return Container(
      padding: EdgeInsets.only(
        left: 24,
        right: 24,
        top: 16,
        bottom: 100 + bottomInset, // Agregado padding extra para compensar el bottom nav bar
      ),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
      ),
      child: Form(
        key: _formKey,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Center(
                child: Container(
                  width: 40,
                  height: 5,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade300,
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
              const SizedBox(height: 24),
              const Text(
                'Registrar Entrenamiento',
                style: TextStyle(
                  fontSize: 24, 
                  fontWeight: FontWeight.w800, 
                  color: Color(0xFF0F172A),
                ),
              ),
              const SizedBox(height: 24),
              TextFormField(
                controller: _ejercicioCtrl,
                decoration: inputDecoration.copyWith(labelText: 'Ejercicio (Ej: Press)'),
                validator: (v) => v!.isEmpty ? 'Requerido' : null,
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: TextFormField(
                      controller: _seriesCtrl,
                      keyboardType: TextInputType.number,
                      decoration: inputDecoration.copyWith(labelText: 'Series'),
                      validator: (v) => v!.isEmpty ? 'Requerido' : null,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: TextFormField(
                      controller: _repeticionesCtrl,
                      decoration: inputDecoration.copyWith(labelText: 'Reps (Ej: 8-12)'),
                      validator: (v) => v!.isEmpty ? 'Requerido' : null,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _tempoCtrl,
                decoration: inputDecoration.copyWith(labelText: 'Tempo (Opcional)'),
              ),
              const SizedBox(height: 32),
              ElevatedButton.icon(
                onPressed: _guardar,
                icon: const Icon(Icons.check, color: Colors.white),
                label: const Text(
                  'Guardar Rutina',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFE63946),
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  elevation: 4,
                  shadowColor: const Color(0xFFE63946).withOpacity(0.5),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
