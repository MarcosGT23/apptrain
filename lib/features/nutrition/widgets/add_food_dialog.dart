import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../presentation/nutrition_controller.dart';

class AddFoodDialog extends ConsumerStatefulWidget {
  final DateTime fechaSeleccionada;

  const AddFoodDialog({Key? key, required this.fechaSeleccionada})
    : super(key: key);

  @override
  ConsumerState<AddFoodDialog> createState() => _AddFoodDialogState();
}

class _AddFoodDialogState extends ConsumerState<AddFoodDialog> {
  final _formKey = GlobalKey<FormState>();
  final _nombreCtrl = TextEditingController();
  final _caloriasCtrl = TextEditingController();
  final _proteinasCtrl = TextEditingController();
  String _tipoSeleccionado = 'Almuerzo';

  final List<String> _tipos = ['Desayuno', 'Almuerzo', 'Cena', 'Snack'];

  void _guardar() {
    if (_formKey.currentState!.validate()) {
      ref
          .read(nutritionControllerProvider)
          .registrarAlimento(
            nombre: _nombreCtrl.text,
            calorias: int.parse(_caloriasCtrl.text),
            proteinas: double.parse(_proteinasCtrl.text),
            tipoComida: _tipoSeleccionado,
            fecha: widget.fechaSeleccionada,
          );
      Navigator.pop(context); // Cierra el modal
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
                'Añadir Alimento',
                style: TextStyle(
                  fontSize: 24, 
                  fontWeight: FontWeight.w800, 
                  color: Color(0xFF0F172A),
                ),
              ),
              const SizedBox(height: 24),
              TextFormField(
                controller: _nombreCtrl,
                decoration: inputDecoration.copyWith(labelText: 'Nombre del alimento o plato'),
                validator: (v) => v!.isEmpty ? 'Requerido' : null,
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: TextFormField(
                      controller: _caloriasCtrl,
                      keyboardType: TextInputType.number,
                      decoration: inputDecoration.copyWith(labelText: 'Calorías (kcal)'),
                      validator: (v) => v!.isEmpty ? 'Requerido' : null,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: TextFormField(
                      controller: _proteinasCtrl,
                      keyboardType: TextInputType.number,
                      decoration: inputDecoration.copyWith(labelText: 'Proteínas (g)'),
                      validator: (v) => v!.isEmpty ? 'Requerido' : null,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<String>(
                value: _tipoSeleccionado,
                decoration: inputDecoration.copyWith(labelText: 'Tipo de Comida'),
                items: _tipos
                    .map((t) => DropdownMenuItem(value: t, child: Text(t)))
                    .toList(),
                onChanged: (val) => setState(() => _tipoSeleccionado = val!),
              ),
              const SizedBox(height: 32),
              ElevatedButton.icon(
                onPressed: _guardar,
                icon: const Icon(Icons.restaurant, color: Colors.white),
                label: const Text(
                  'Guardar Alimento',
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
