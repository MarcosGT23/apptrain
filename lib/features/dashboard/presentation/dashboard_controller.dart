import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:drift/drift.dart';
import '../../../core/providers.dart';
import '../../../core/database/app_database.dart';

// Un modelo simple para agrupar los datos del día
class ResumenDia {
  final ObjetivosDiario objetivos;
  final int caloriasConsumidas;
  final RutinasCompletada? ultimaRutina; 

  ResumenDia({
    required this.objetivos,
    required this.caloriasConsumidas,
    this.ultimaRutina,
  });

  int get caloriasRestantes => objetivos.caloriasMeta - caloriasConsumidas;
}

// Proveedor que escucha en tiempo real los cambios del día
final resumenDiaProvider = StreamProvider<ResumenDia>((ref) {
  final db = ref.watch(databaseProvider);
  final hoy = DateTime.now();

  return Stream.periodic(const Duration(seconds: 1)).asyncMap((_) async {
    final objetivos = await db.authDao.obtenerUltimoObjetivo();
    if (objetivos == null) throw Exception('No hay objetivos');

    final comidas = await db.nutritionDao.observarComidasDelDia(hoy).first;
    final consumidas = comidas.fold<int>(0, (sum, item) => sum + item.calorias);

    // OBTENER LA ÚLTIMA RUTINA REGISTRADA (sea de hoy o no)
    final ultimaRutina = await (db.select(db.rutinasCompletadas)
          ..orderBy([(r) => OrderingTerm(expression: r.fechaRealizacion, mode: OrderingMode.desc)])
          ..limit(1))
        .getSingleOrNull();

    return ResumenDia(
      objetivos: objetivos,
      caloriasConsumidas: consumidas,
      ultimaRutina: ultimaRutina, 
    );
  });
});
