import 'dart:io';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;

// Este archivo será generado automáticamente por Drift más adelante
import 'daos/auth_dao.dart';
import 'daos/nutrition_dao.dart';
import 'daos/workout_dao.dart';
part 'app_database.g.dart';

// --- DEFINICIÓN DE TABLAS ---

class Usuarios extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get nombre => text()();
  TextColumn get carnetHash => text().unique()();
  TextColumn get codigoAcceso => text()();
  RealColumn get pesoActual => real()();
  IntColumn get alturaCm => integer()();
  RealColumn get metaPeso => real()();
}

class ObjetivosDiarios extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get caloriasMeta => integer()();
  IntColumn get proteinasG => integer()();
  IntColumn get carbohidratosG => integer()();
  IntColumn get grasasG => integer()();
  DateTimeColumn get fechaCalculo => dateTime()();
}

class RutinasCompletadas extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get ejercicio => text()(); // Antes nombreRutina
  IntColumn get series => integer()();
  TextColumn get repeticiones => text()(); // Permite "10", "8-12" o "Fallo"
  TextColumn get tempo => text().nullable()(); // Ej: "3-1-X-1"
  DateTimeColumn get fechaRealizacion => dateTime()();
  BoolColumn get completado => boolean().withDefault(const Constant(false))();
}

class RegistroComidas extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get nombreAlimento => text()();
  IntColumn get calorias => integer()();
  RealColumn get proteinasG => real().nullable()();
  DateTimeColumn get fechaConsumo => dateTime()();
  TextColumn get tipoComida => text().nullable()(); // Ej: Desayuno, Almuerzo
}

// --- CONFIGURACIÓN DE LA BASE DE DATOS ---

@DriftDatabase(
  tables: [Usuarios, ObjetivosDiarios, RutinasCompletadas, RegistroComidas],
  daos: [AuthDao, NutritionDao, WorkoutDao], // <-- AÑADE ESTA LÍNEA
)
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  @override
  int get schemaVersion => 2;

  @override
  MigrationStrategy get migration {
    return MigrationStrategy(
      onCreate: (Migrator m) async {
        await m.createAll();
      },
      onUpgrade: (Migrator m, int from, int to) async {
        if (from < 2) {
          for (final table in allTables) {
            await m.drop(table);
          }
          await m.createAll();
        }
      },
    );
  }
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    // Encuentra la carpeta de documentos del dispositivo para guardar la base de datos
    final dbFolder = await getApplicationDocumentsDirectory();
    final file = File(p.join(dbFolder.path, 'entrenador_db.sqlite'));

    return NativeDatabase.createInBackground(file);
  });
}
