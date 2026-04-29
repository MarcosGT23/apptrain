import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'auth_controller.dart';

// 1. ConsumerStatefulWidget para acceder a ref
class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen({Key? key}) : super(key: key);

  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen> {
  final _formKey = GlobalKey<FormState>();

  // Controladores para los campos de texto
  final _nombreCtrl = TextEditingController(text: 'Hernan Romero Villca');
  final _carnetCtrl = TextEditingController();
  final _codigoCtrl = TextEditingController();
  final _pesoActualCtrl = TextEditingController(text: '105.0');
  final _alturaCtrl = TextEditingController(text: '178');
  final _metaPesoCtrl = TextEditingController(text: '78.0');

  @override
  void dispose() {
    _nombreCtrl.dispose();
    _carnetCtrl.dispose();
    _codigoCtrl.dispose();
    _pesoActualCtrl.dispose();
    _alturaCtrl.dispose();
    _metaPesoCtrl.dispose();
    super.dispose();
  }

  // 2. Lógica del botón: ahora async y conectada a Riverpod
  Future<void> _guardarDatos() async {
    if (_formKey.currentState!.validate()) {
      await ref.read(authControllerProvider.notifier).registrarUsuario(
        nombre: _nombreCtrl.text.trim(),
        carnet: _carnetCtrl.text.trim(),
        codigoAcceso: _codigoCtrl.text.trim(),
        pesoActual: double.parse(_pesoActualCtrl.text.trim()),
        alturaCm: int.parse(_alturaCtrl.text.trim()),
        metaPeso: double.parse(_metaPesoCtrl.text.trim()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    // 3. Escuchar el estado para mostrar errores o navegar
    ref.listen<AsyncValue<void>>(
      authControllerProvider,
      (previous, next) {
        next.when(
          data: (_) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('¡Objetivos calculados y guardados!'),
                backgroundColor: Colors.green,
              ),
            );
            context.go('/dashboard');
          },
          error: (error, _) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(error.toString()),
                backgroundColor: Colors.red,
              ),
            );
          },
          loading: () {},
        );
      },
    );

    // Observamos el estado para deshabilitar el botón mientras carga
    final authState = ref.watch(authControllerProvider);

    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24.0),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Text(
                    'Configura tu Perfil',
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF0F172A),
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Ingresa tus datos para personalizar tus macros y rutinas.',
                    style: TextStyle(color: Colors.grey),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 32),

                  _buildTextField(_nombreCtrl, 'Nombre', Icons.person),
                  const SizedBox(height: 16),
                  _buildTextField(
                    _carnetCtrl,
                    'Carnet de Identidad',
                    Icons.badge,
                    isNumber: true,
                  ),
                  const SizedBox(height: 16),
                  _buildTextField(
                    _codigoCtrl,
                    'Código de Acceso',
                    Icons.lock,
                    obscureText: true,
                  ),
                  const SizedBox(height: 16),

                  Row(
                    children: [
                      Expanded(
                        child: _buildTextField(
                          _pesoActualCtrl,
                          'Peso Actual (kg)',
                          Icons.monitor_weight,
                          isNumber: true,
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: _buildTextField(
                          _alturaCtrl,
                          'Altura (cm)',
                          Icons.height,
                          isNumber: true,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  _buildTextField(
                    _metaPesoCtrl,
                    'Peso Meta (kg)',
                    Icons.flag,
                    isNumber: true,
                  ),

                  const SizedBox(height: 32),
                  ElevatedButton(
                    onPressed: authState.isLoading ? null : _guardarDatos,
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      backgroundColor: const Color(0xFF3B82F6),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      elevation: 0,
                    ),
                    child: authState.isLoading
                        ? const CircularProgressIndicator(color: Colors.white)
                        : const Text(
                            'Calcular y Empezar',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  // Widget reutilizable para los inputs
  Widget _buildTextField(
    TextEditingController controller,
    String label,
    IconData icon, {
    bool isNumber = false,
    bool obscureText = false,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: isNumber
          ? const TextInputType.numberWithOptions(decimal: true)
          : TextInputType.text,
      obscureText: obscureText,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon, color: Colors.grey.shade600),
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.grey.shade200),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFF3B82F6), width: 2),
        ),
      ),
      validator: (value) => value!.isEmpty ? 'Campo requerido' : null,
    );
  }
}
