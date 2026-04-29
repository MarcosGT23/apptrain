import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/providers.dart';
import '../../../core/database/app_database.dart';
import '../../../core/database/daos/nutrition_dao.dart';

// Proveedor para acceder a las funciones de guardar/eliminar
final nutritionControllerProvider = Provider<NutritionController>((ref) {
  final db = ref.watch(databaseProvider);
  return NutritionController(db.nutritionDao);
});

// Proveedor que escucha las comidas del día en TIEMPO REAL
final comidasHoyProvider =
    StreamProvider.family<List<RegistroComida>, DateTime>((ref, fecha) {
      final db = ref.watch(databaseProvider);
      return db.nutritionDao.observarComidasDelDia(fecha);
    });

class NutritionController {
  final NutritionDao _dao;

  NutritionController(this._dao);

  Future<void> registrarAlimento({
    required String nombre,
    required int calorias,
    required double proteinas,
    required String tipoComida,
    required DateTime fecha,
  }) async {
    final nuevaComida = RegistroComidasCompanion(
      nombreAlimento: Value(nombre),
      calorias: Value(calorias),
      proteinasG: Value(proteinas),
      fechaConsumo: Value(fecha),
      tipoComida: Value(tipoComida),
    );

    await _dao.registrarComida(nuevaComida);
  }

  Future<void> borrarAlimento(int id) async {
    await _dao.eliminarComida(id);
  }
}
