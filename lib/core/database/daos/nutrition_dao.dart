import 'package:drift/drift.dart';
import '../app_database.dart';

part 'nutrition_dao.g.dart';

@DriftAccessor(tables: [RegistroComidas])
class NutritionDao extends DatabaseAccessor<AppDatabase>
    with _$NutritionDaoMixin {
  NutritionDao(AppDatabase db) : super(db);

  Future<int> registrarComida(RegistroComidasCompanion comida) {
    return into(registroComidas).insert(comida);
  }

  Future<bool> eliminarComida(int idComida) async {
    final rowsDeleted =
        await (delete(registroComidas)..where((c) => c.id.equals(idComida)))
            .go();
    return rowsDeleted > 0;
  }

  /// Retorna un Stream con las comidas de un día específico.
  /// Si agregas una comida, la UI se actualizará al instante gracias al Stream.
  Stream<List<RegistroComida>> observarComidasDelDia(DateTime fecha) {
    // Normalizamos la fecha para buscar desde las 00:00 hasta las 23:59
    final inicioDia = DateTime(fecha.year, fecha.month, fecha.day);
    final finDia = inicioDia.add(const Duration(days: 1));

    return (select(registroComidas)..where(
          (c) =>
              c.fechaConsumo.isBiggerOrEqualValue(inicioDia) &
              c.fechaConsumo.isSmallerThanValue(finDia),
        ))
        .watch();
  }
}
