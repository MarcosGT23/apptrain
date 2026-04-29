// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'nutrition_dao.dart';

// ignore_for_file: type=lint
mixin _$NutritionDaoMixin on DatabaseAccessor<AppDatabase> {
  $RegistroComidasTable get registroComidas => attachedDatabase.registroComidas;
  NutritionDaoManager get managers => NutritionDaoManager(this);
}

class NutritionDaoManager {
  final _$NutritionDaoMixin _db;
  NutritionDaoManager(this._db);
  $$RegistroComidasTableTableManager get registroComidas =>
      $$RegistroComidasTableTableManager(
        _db.attachedDatabase,
        _db.registroComidas,
      );
}
