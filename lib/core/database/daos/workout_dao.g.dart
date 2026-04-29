// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'workout_dao.dart';

// ignore_for_file: type=lint
mixin _$WorkoutDaoMixin on DatabaseAccessor<AppDatabase> {
  $RutinasCompletadasTable get rutinasCompletadas =>
      attachedDatabase.rutinasCompletadas;
  WorkoutDaoManager get managers => WorkoutDaoManager(this);
}

class WorkoutDaoManager {
  final _$WorkoutDaoMixin _db;
  WorkoutDaoManager(this._db);
  $$RutinasCompletadasTableTableManager get rutinasCompletadas =>
      $$RutinasCompletadasTableTableManager(
        _db.attachedDatabase,
        _db.rutinasCompletadas,
      );
}
