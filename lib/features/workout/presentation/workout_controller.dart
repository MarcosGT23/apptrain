import 'dart:io';
import 'package:csv/csv.dart';
import 'package:drift/drift.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/providers.dart';
import '../../../core/database/app_database.dart';
import '../../../core/database/daos/workout_dao.dart';

final workoutControllerProvider = Provider<WorkoutController>((ref) {
  final db = ref.watch(databaseProvider);
  return WorkoutController(db.workoutDao);
});

final rutinasDiaProvider =
    StreamProvider.family<List<RutinasCompletada>, DateTime>((ref, fecha) {
      final db = ref.watch(databaseProvider);
      return db.workoutDao.observarRutinasDelDia(fecha);
    });

class WorkoutController {
  final WorkoutDao _dao;

  WorkoutController(this._dao);

  Future<void> importarRutinasCSV() async {
    try {
      // 1. Abrir el selector de archivos
      FilePickerResult? result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['csv'],
      );

      if (result != null && result.files.single.path != null) {
        final file = File(result.files.single.path!);
        final inputString = await file.readAsString();

        // 2. Auto-detectar delimitador y decodificar el CSV
        final String delimiter = inputString.contains(';') ? ';' : ',';

        final List<List<dynamic>> rowsAsListOfValues = CsvToListConverter(
          fieldDelimiter: delimiter,
          // Al no especificar eol, asume el por defecto o podemos intentar el general
        ).convert(inputString);

        List<RutinasCompletadasCompanion> rutinasAImportar = [];
        String primerError = '';

        // 3. Mapear las filas ignorando la cabecera (i = 1)
        for (int i = 1; i < rowsAsListOfValues.length; i++) {
          final row = rowsAsListOfValues[i];
          if (row.isEmpty) continue;

          // Necesitamos 4 columnas en el CSV (Ejercicio, Series, Reps, Tempo)
          if (row.length < 4) {
            if (primerError.isEmpty) {
              primerError =
                  'La fila ${i + 1} tiene ${row.length} columnas en lugar de 4.';
            }
            continue;
          }

          rutinasAImportar.add(
            RutinasCompletadasCompanion(
              ejercicio: Value(row[0].toString()),
              series: Value(int.tryParse(row[1].toString().trim()) ?? 0),
              repeticiones: Value(row[2].toString().trim()),
              tempo: Value(row[3].toString().trim()),
              fechaRealizacion: Value(DateTime.now()),
              completado: const Value(false),
            ),
          );
        }

        // 4. Insertar todo de golpe en la base de datos
        if (rutinasAImportar.isNotEmpty) {
          await _dao.importarRutinasDesdeCSV(rutinasAImportar);
        } else {
          throw Exception(
            'No se encontraron filas con el formato correcto en el CSV. $primerError',
          );
        }
      }
    } catch (e) {
      throw Exception('Error al procesar el archivo CSV: $e');
    }
  }

  // Actualiza también el método manual para que coincida con los nuevos datos
  Future<void> registrarRutinaManual({
    required String ejercicio,
    required int series,
    required String repeticiones,
    required String tempo,
    required DateTime fecha,
  }) async {
    final nuevaRutina = RutinasCompletadasCompanion(
      ejercicio: Value(ejercicio),
      series: Value(series),
      repeticiones: Value(repeticiones),
      tempo: Value(tempo),
      fechaRealizacion: Value(fecha),
    );
    await _dao.registrarRutinaCompletada(nuevaRutina);
  }

  Future<void> actualizarEstado(int id, bool estado) async {
    await _dao.alternarEstadoRutina(id, estado);
    // Como usamos Streams en Riverpod, el Dashboard y esta lista se actualizarán solos.
  }

  Future<void> borrarRutina(int id) async {
    await _dao.borrarRutina(id);
  }
}
