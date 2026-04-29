import 'package:drift/drift.dart';
import '../app_database.dart';

part 'workout_dao.g.dart';

@DriftAccessor(tables: [RutinasCompletadas])
class WorkoutDao extends DatabaseAccessor<AppDatabase> with _$WorkoutDaoMixin {
  WorkoutDao(AppDatabase db) : super(db);

  Future<int> registrarRutinaCompletada(RutinasCompletadasCompanion rutina) {
    return into(rutinasCompletadas).insert(rutina);
  }

  /// Inserta múltiples rutinas de golpe (Ideal para cuando leas el archivo CSV)
  Future<void> importarRutinasDesdeCSV(
    List<RutinasCompletadasCompanion> rutinas,
  ) async {
    await batch((batch) {
      batch.insertAll(rutinasCompletadas, rutinas);
    });
  }

  Future<void> alternarEstadoRutina(int id, bool nuevoEstado) {
    return (update(rutinasCompletadas)..where((t) => t.id.equals(id))).write(
      RutinasCompletadasCompanion(completado: Value(nuevoEstado)),
    );
  }

  Future<void> borrarRutina(int id) {
    return (delete(rutinasCompletadas)..where((t) => t.id.equals(id))).go();
  }

  /// Observa las rutinas de hoy para reflejar las calorías quemadas en el Dashboard
  Stream<List<RutinasCompletada>> observarRutinasDelDia(DateTime fecha) {
    final inicioDia = DateTime(fecha.year, fecha.month, fecha.day);
    final finDia = inicioDia.add(const Duration(days: 1));

    return (select(rutinasCompletadas)..where(
          (r) =>
              r.fechaRealizacion.isBiggerOrEqualValue(inicioDia) &
              r.fechaRealizacion.isSmallerThanValue(finDia),
        ))
        .watch();
  }
}
