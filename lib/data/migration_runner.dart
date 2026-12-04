import 'package:isar_community/isar.dart';

import 'isar_entities.dart';

class DatabaseMigration {
  const DatabaseMigration(this.toVersion, this.apply);

  final int toVersion;
  final Future<void> Function(Isar isar) apply;
}

/// Applies forward-only, transactionally recorded schema/data migrations.
class MigrationRunner {
  const MigrationRunner(this._migrations);

  static const schemaVersionKey = 'schemaVersion';
  final List<DatabaseMigration> _migrations;

  Future<void> migrate(Isar isar) async {
    await isar.writeTxn(() async {
      var metadata = await isar.databaseMetadataEntitys
          .filter()
          .keyEqualTo(schemaVersionKey)
          .findFirst();
      metadata ??= DatabaseMetadataEntity()
        ..key = schemaVersionKey
        ..intValue = 0;

      final orderedMigrations = [..._migrations]
        ..sort((a, b) => a.toVersion.compareTo(b.toVersion));
      for (final migration in orderedMigrations) {
        if (migration.toVersion > metadata.intValue) {
          await migration.apply(isar);
          metadata.intValue = migration.toVersion;
        }
      }
      await isar.databaseMetadataEntitys.put(metadata);
    });
  }
}

final defaultMigrations = MigrationRunner([
  DatabaseMigration(1, (_) async {}),
  DatabaseMigration(2, (_) async {}),
  // Isar creates the case collections from the registered schemas. Do not
  // decrypt, copy, or rewrite pre-case records during this forward-only step.
  DatabaseMigration(3, (_) async {}),
  // Existing retained weather refreshes are obsolete. They must be removed
  // before pending-sync deserialization stops recognizing the weather kind.
  DatabaseMigration(4, (isar) async {
    await isar.pendingSyncEntitys.filter().kindEqualTo('weather').deleteAll();
  }),
]);
