import 'dart:async';
import 'dart:convert';
import 'package:crypto/crypto.dart';
import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/providers.dart';
import '../../../core/utils/calculator_service.dart';
import '../../../core/database/app_database.dart';
import '../../../core/database/daos/auth_dao.dart';

// Proveedor del controlador que usaremos en la UI
final authControllerProvider =
    AsyncNotifierProvider<AuthController, void>(() {
      return AuthController();
    });

class AuthController extends AsyncNotifier<void> {
  late AuthDao _authDao;

  @override
  FutureOr<void> build() {
    _authDao = ref.watch(authDaoProvider);
    return null;
  }

  /// Genera un Hash SHA-256 a partir del carnet
  String _hashearCarnet(String carnet) {
    final bytes = utf8.encode(carnet);
    final digest = sha256.convert(bytes);
    return digest.toString();
  }

  Future<void> registrarUsuario({
    required String nombre,
    required String carnet,
    required String codigoAcceso,
    required double pesoActual,
    required int alturaCm,
    required double metaPeso,
  }) async {
    state = const AsyncLoading();

    try {
      final carnetHash = _hashearCarnet(carnet);

      // 1. Crear el objeto Usuario para Drift
      final nuevoUsuario = UsuariosCompanion(
        nombre: Value(nombre),
        carnetHash: Value(carnetHash),
        codigoAcceso: Value(codigoAcceso),
        pesoActual: Value(pesoActual),
        alturaCm: Value(alturaCm),
        metaPeso: Value(metaPeso),
      );

      // 2. Guardar en SQLite y obtener el ID generado
      await _authDao.registrarUsuario(nuevoUsuario);

      // 3. Calcular los macros y calorías meta
      final objetivos = CalculatorService.calcularMacros(
        pesoActual: pesoActual,
        alturaCm: alturaCm,
        metaPeso: metaPeso,
      );

      // 4. Guardar los objetivos en SQLite
      await _authDao.guardarObjetivos(objetivos);

      // Si todo sale bien, actualizamos el estado a éxito
      state = const AsyncData(null);
    } catch (e, stackTrace) {
      // Si el carnet ya existe, SQLite lanzará una excepción de unicidad
      state = AsyncError(
        'Error al registrar: Puede que el carnet ya esté en uso',
        stackTrace,
      );
    }
  }
}
