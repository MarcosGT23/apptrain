// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'auth_dao.dart';

// ignore_for_file: type=lint
mixin _$AuthDaoMixin on DatabaseAccessor<AppDatabase> {
  $UsuariosTable get usuarios => attachedDatabase.usuarios;
  $ObjetivosDiariosTable get objetivosDiarios =>
      attachedDatabase.objetivosDiarios;
  AuthDaoManager get managers => AuthDaoManager(this);
}

class AuthDaoManager {
  final _$AuthDaoMixin _db;
  AuthDaoManager(this._db);
  $$UsuariosTableTableManager get usuarios =>
      $$UsuariosTableTableManager(_db.attachedDatabase, _db.usuarios);
  $$ObjetivosDiariosTableTableManager get objetivosDiarios =>
      $$ObjetivosDiariosTableTableManager(
        _db.attachedDatabase,
        _db.objetivosDiarios,
      );
}
