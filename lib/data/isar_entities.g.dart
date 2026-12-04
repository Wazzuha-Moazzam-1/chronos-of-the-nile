// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'isar_entities.dart';

// **************************************************************************
// IsarCollectionGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

extension GetDatabaseMetadataEntityCollection on Isar {
  IsarCollection<DatabaseMetadataEntity> get databaseMetadataEntitys =>
      this.collection();
}

const DatabaseMetadataEntitySchema = CollectionSchema(
  name: r'DatabaseMetadataEntity',
  id: -3185249011575510550,
  properties: {
    r'intValue': PropertySchema(
      id: 0,
      name: r'intValue',
      type: IsarType.long,
    ),
    r'key': PropertySchema(
      id: 1,
      name: r'key',
      type: IsarType.string,
    )
  },
  estimateSize: _databaseMetadataEntityEstimateSize,
  serialize: _databaseMetadataEntitySerialize,
  deserialize: _databaseMetadataEntityDeserialize,
  deserializeProp: _databaseMetadataEntityDeserializeProp,
  idName: r'id',
  indexes: {
    r'key': IndexSchema(
      id: -4906094122524121629,
      name: r'key',
      unique: true,
      replace: true,
      properties: [
        IndexPropertySchema(
          name: r'key',
          type: IndexType.hash,
          caseSensitive: true,
        )
      ],
    )
  },
  links: {},
  embeddedSchemas: {},
  getId: _databaseMetadataEntityGetId,
  getLinks: _databaseMetadataEntityGetLinks,
  attach: _databaseMetadataEntityAttach,
  version: '3.4.1',
);

int _databaseMetadataEntityEstimateSize(
  DatabaseMetadataEntity object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  bytesCount += 3 + object.key.length * 3;
  return bytesCount;
}

void _databaseMetadataEntitySerialize(
  DatabaseMetadataEntity object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeLong(offsets[0], object.intValue);
  writer.writeString(offsets[1], object.key);
}

DatabaseMetadataEntity _databaseMetadataEntityDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = DatabaseMetadataEntity();
  object.id = id;
  object.intValue = reader.readLong(offsets[0]);
  object.key = reader.readString(offsets[1]);
  return object;
}

P _databaseMetadataEntityDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readLong(offset)) as P;
    case 1:
      return (reader.readString(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

Id _databaseMetadataEntityGetId(DatabaseMetadataEntity object) {
  return object.id;
}

List<IsarLinkBase<dynamic>> _databaseMetadataEntityGetLinks(
    DatabaseMetadataEntity object) {
  return [];
}

void _databaseMetadataEntityAttach(
    IsarCollection<dynamic> col, Id id, DatabaseMetadataEntity object) {
  object.id = id;
}

extension DatabaseMetadataEntityByIndex
    on IsarCollection<DatabaseMetadataEntity> {
  Future<DatabaseMetadataEntity?> getByKey(String key) {
    return getByIndex(r'key', [key]);
  }

  DatabaseMetadataEntity? getByKeySync(String key) {
    return getByIndexSync(r'key', [key]);
  }

  Future<bool> deleteByKey(String key) {
    return deleteByIndex(r'key', [key]);
  }

  bool deleteByKeySync(String key) {
    return deleteByIndexSync(r'key', [key]);
  }

  Future<List<DatabaseMetadataEntity?>> getAllByKey(List<String> keyValues) {
    final values = keyValues.map((e) => [e]).toList();
    return getAllByIndex(r'key', values);
  }

  List<DatabaseMetadataEntity?> getAllByKeySync(List<String> keyValues) {
    final values = keyValues.map((e) => [e]).toList();
    return getAllByIndexSync(r'key', values);
  }

  Future<int> deleteAllByKey(List<String> keyValues) {
    final values = keyValues.map((e) => [e]).toList();
    return deleteAllByIndex(r'key', values);
  }

  int deleteAllByKeySync(List<String> keyValues) {
    final values = keyValues.map((e) => [e]).toList();
    return deleteAllByIndexSync(r'key', values);
  }

  Future<Id> putByKey(DatabaseMetadataEntity object) {
    return putByIndex(r'key', object);
  }

  Id putByKeySync(DatabaseMetadataEntity object, {bool saveLinks = true}) {
    return putByIndexSync(r'key', object, saveLinks: saveLinks);
  }

  Future<List<Id>> putAllByKey(List<DatabaseMetadataEntity> objects) {
    return putAllByIndex(r'key', objects);
  }

  List<Id> putAllByKeySync(List<DatabaseMetadataEntity> objects,
      {bool saveLinks = true}) {
    return putAllByIndexSync(r'key', objects, saveLinks: saveLinks);
  }
}

extension DatabaseMetadataEntityQueryWhereSort
    on QueryBuilder<DatabaseMetadataEntity, DatabaseMetadataEntity, QWhere> {
  QueryBuilder<DatabaseMetadataEntity, DatabaseMetadataEntity, QAfterWhere>
      anyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }
}

extension DatabaseMetadataEntityQueryWhere on QueryBuilder<
    DatabaseMetadataEntity, DatabaseMetadataEntity, QWhereClause> {
  QueryBuilder<DatabaseMetadataEntity, DatabaseMetadataEntity,
      QAfterWhereClause> idEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: id,
        upper: id,
      ));
    });
  }

  QueryBuilder<DatabaseMetadataEntity, DatabaseMetadataEntity,
      QAfterWhereClause> idNotEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(
              IdWhereClause.lessThan(upper: id, includeUpper: false),
            )
            .addWhereClause(
              IdWhereClause.greaterThan(lower: id, includeLower: false),
            );
      } else {
        return query
            .addWhereClause(
              IdWhereClause.greaterThan(lower: id, includeLower: false),
            )
            .addWhereClause(
              IdWhereClause.lessThan(upper: id, includeUpper: false),
            );
      }
    });
  }

  QueryBuilder<DatabaseMetadataEntity, DatabaseMetadataEntity,
      QAfterWhereClause> idGreaterThan(Id id, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: id, includeLower: include),
      );
    });
  }

  QueryBuilder<DatabaseMetadataEntity, DatabaseMetadataEntity,
      QAfterWhereClause> idLessThan(Id id, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: id, includeUpper: include),
      );
    });
  }

  QueryBuilder<DatabaseMetadataEntity, DatabaseMetadataEntity,
      QAfterWhereClause> idBetween(
    Id lowerId,
    Id upperId, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: lowerId,
        includeLower: includeLower,
        upper: upperId,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<DatabaseMetadataEntity, DatabaseMetadataEntity,
      QAfterWhereClause> keyEqualTo(String key) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.equalTo(
        indexName: r'key',
        value: [key],
      ));
    });
  }

  QueryBuilder<DatabaseMetadataEntity, DatabaseMetadataEntity,
      QAfterWhereClause> keyNotEqualTo(String key) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'key',
              lower: [],
              upper: [key],
              includeUpper: false,
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'key',
              lower: [key],
              includeLower: false,
              upper: [],
            ));
      } else {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'key',
              lower: [key],
              includeLower: false,
              upper: [],
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'key',
              lower: [],
              upper: [key],
              includeUpper: false,
            ));
      }
    });
  }
}

extension DatabaseMetadataEntityQueryFilter on QueryBuilder<
    DatabaseMetadataEntity, DatabaseMetadataEntity, QFilterCondition> {
  QueryBuilder<DatabaseMetadataEntity, DatabaseMetadataEntity,
      QAfterFilterCondition> idEqualTo(Id value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<DatabaseMetadataEntity, DatabaseMetadataEntity,
      QAfterFilterCondition> idGreaterThan(
    Id value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<DatabaseMetadataEntity, DatabaseMetadataEntity,
      QAfterFilterCondition> idLessThan(
    Id value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<DatabaseMetadataEntity, DatabaseMetadataEntity,
      QAfterFilterCondition> idBetween(
    Id lower,
    Id upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'id',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<DatabaseMetadataEntity, DatabaseMetadataEntity,
      QAfterFilterCondition> intValueEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'intValue',
        value: value,
      ));
    });
  }

  QueryBuilder<DatabaseMetadataEntity, DatabaseMetadataEntity,
      QAfterFilterCondition> intValueGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'intValue',
        value: value,
      ));
    });
  }

  QueryBuilder<DatabaseMetadataEntity, DatabaseMetadataEntity,
      QAfterFilterCondition> intValueLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'intValue',
        value: value,
      ));
    });
  }

  QueryBuilder<DatabaseMetadataEntity, DatabaseMetadataEntity,
      QAfterFilterCondition> intValueBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'intValue',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<DatabaseMetadataEntity, DatabaseMetadataEntity,
      QAfterFilterCondition> keyEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'key',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<DatabaseMetadataEntity, DatabaseMetadataEntity,
      QAfterFilterCondition> keyGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'key',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<DatabaseMetadataEntity, DatabaseMetadataEntity,
      QAfterFilterCondition> keyLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'key',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<DatabaseMetadataEntity, DatabaseMetadataEntity,
      QAfterFilterCondition> keyBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'key',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<DatabaseMetadataEntity, DatabaseMetadataEntity,
      QAfterFilterCondition> keyStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'key',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<DatabaseMetadataEntity, DatabaseMetadataEntity,
      QAfterFilterCondition> keyEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'key',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<DatabaseMetadataEntity, DatabaseMetadataEntity,
          QAfterFilterCondition>
      keyContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'key',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<DatabaseMetadataEntity, DatabaseMetadataEntity,
          QAfterFilterCondition>
      keyMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'key',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<DatabaseMetadataEntity, DatabaseMetadataEntity,
      QAfterFilterCondition> keyIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'key',
        value: '',
      ));
    });
  }

  QueryBuilder<DatabaseMetadataEntity, DatabaseMetadataEntity,
      QAfterFilterCondition> keyIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'key',
        value: '',
      ));
    });
  }
}

extension DatabaseMetadataEntityQueryObject on QueryBuilder<
    DatabaseMetadataEntity, DatabaseMetadataEntity, QFilterCondition> {}

extension DatabaseMetadataEntityQueryLinks on QueryBuilder<
    DatabaseMetadataEntity, DatabaseMetadataEntity, QFilterCondition> {}

extension DatabaseMetadataEntityQuerySortBy
    on QueryBuilder<DatabaseMetadataEntity, DatabaseMetadataEntity, QSortBy> {
  QueryBuilder<DatabaseMetadataEntity, DatabaseMetadataEntity, QAfterSortBy>
      sortByIntValue() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'intValue', Sort.asc);
    });
  }

  QueryBuilder<DatabaseMetadataEntity, DatabaseMetadataEntity, QAfterSortBy>
      sortByIntValueDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'intValue', Sort.desc);
    });
  }

  QueryBuilder<DatabaseMetadataEntity, DatabaseMetadataEntity, QAfterSortBy>
      sortByKey() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'key', Sort.asc);
    });
  }

  QueryBuilder<DatabaseMetadataEntity, DatabaseMetadataEntity, QAfterSortBy>
      sortByKeyDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'key', Sort.desc);
    });
  }
}

extension DatabaseMetadataEntityQuerySortThenBy on QueryBuilder<
    DatabaseMetadataEntity, DatabaseMetadataEntity, QSortThenBy> {
  QueryBuilder<DatabaseMetadataEntity, DatabaseMetadataEntity, QAfterSortBy>
      thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<DatabaseMetadataEntity, DatabaseMetadataEntity, QAfterSortBy>
      thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<DatabaseMetadataEntity, DatabaseMetadataEntity, QAfterSortBy>
      thenByIntValue() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'intValue', Sort.asc);
    });
  }

  QueryBuilder<DatabaseMetadataEntity, DatabaseMetadataEntity, QAfterSortBy>
      thenByIntValueDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'intValue', Sort.desc);
    });
  }

  QueryBuilder<DatabaseMetadataEntity, DatabaseMetadataEntity, QAfterSortBy>
      thenByKey() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'key', Sort.asc);
    });
  }

  QueryBuilder<DatabaseMetadataEntity, DatabaseMetadataEntity, QAfterSortBy>
      thenByKeyDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'key', Sort.desc);
    });
  }
}

extension DatabaseMetadataEntityQueryWhereDistinct
    on QueryBuilder<DatabaseMetadataEntity, DatabaseMetadataEntity, QDistinct> {
  QueryBuilder<DatabaseMetadataEntity, DatabaseMetadataEntity, QDistinct>
      distinctByIntValue() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'intValue');
    });
  }

  QueryBuilder<DatabaseMetadataEntity, DatabaseMetadataEntity, QDistinct>
      distinctByKey({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'key', caseSensitive: caseSensitive);
    });
  }
}

extension DatabaseMetadataEntityQueryProperty on QueryBuilder<
    DatabaseMetadataEntity, DatabaseMetadataEntity, QQueryProperty> {
  QueryBuilder<DatabaseMetadataEntity, int, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<DatabaseMetadataEntity, int, QQueryOperations>
      intValueProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'intValue');
    });
  }

  QueryBuilder<DatabaseMetadataEntity, String, QQueryOperations> keyProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'key');
    });
  }
}

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

extension GetConsentRecordEntityCollection on Isar {
  IsarCollection<ConsentRecordEntity> get consentRecordEntitys =>
      this.collection();
}

const ConsentRecordEntitySchema = CollectionSchema(
  name: r'ConsentRecordEntity',
  id: 8864000986277830000,
  properties: {
    r'sharingDecision': PropertySchema(
      id: 0,
      name: r'sharingDecision',
      type: IsarType.string,
    ),
    r'sharingDecisionAt': PropertySchema(
      id: 1,
      name: r'sharingDecisionAt',
      type: IsarType.dateTime,
    ),
    r'shownAt': PropertySchema(
      id: 2,
      name: r'shownAt',
      type: IsarType.dateTime,
    )
  },
  estimateSize: _consentRecordEntityEstimateSize,
  serialize: _consentRecordEntitySerialize,
  deserialize: _consentRecordEntityDeserialize,
  deserializeProp: _consentRecordEntityDeserializeProp,
  idName: r'id',
  indexes: {},
  links: {},
  embeddedSchemas: {},
  getId: _consentRecordEntityGetId,
  getLinks: _consentRecordEntityGetLinks,
  attach: _consentRecordEntityAttach,
  version: '3.4.1',
);

int _consentRecordEntityEstimateSize(
  ConsentRecordEntity object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  bytesCount += 3 + object.sharingDecision.length * 3;
  return bytesCount;
}

void _consentRecordEntitySerialize(
  ConsentRecordEntity object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeString(offsets[0], object.sharingDecision);
  writer.writeDateTime(offsets[1], object.sharingDecisionAt);
  writer.writeDateTime(offsets[2], object.shownAt);
}

ConsentRecordEntity _consentRecordEntityDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = ConsentRecordEntity();
  object.id = id;
  object.sharingDecision = reader.readString(offsets[0]);
  object.sharingDecisionAt = reader.readDateTime(offsets[1]);
  object.shownAt = reader.readDateTime(offsets[2]);
  return object;
}

P _consentRecordEntityDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readString(offset)) as P;
    case 1:
      return (reader.readDateTime(offset)) as P;
    case 2:
      return (reader.readDateTime(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

Id _consentRecordEntityGetId(ConsentRecordEntity object) {
  return object.id;
}

List<IsarLinkBase<dynamic>> _consentRecordEntityGetLinks(
    ConsentRecordEntity object) {
  return [];
}

void _consentRecordEntityAttach(
    IsarCollection<dynamic> col, Id id, ConsentRecordEntity object) {
  object.id = id;
}

extension ConsentRecordEntityQueryWhereSort
    on QueryBuilder<ConsentRecordEntity, ConsentRecordEntity, QWhere> {
  QueryBuilder<ConsentRecordEntity, ConsentRecordEntity, QAfterWhere> anyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }
}

extension ConsentRecordEntityQueryWhere
    on QueryBuilder<ConsentRecordEntity, ConsentRecordEntity, QWhereClause> {
  QueryBuilder<ConsentRecordEntity, ConsentRecordEntity, QAfterWhereClause>
      idEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: id,
        upper: id,
      ));
    });
  }

  QueryBuilder<ConsentRecordEntity, ConsentRecordEntity, QAfterWhereClause>
      idNotEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(
              IdWhereClause.lessThan(upper: id, includeUpper: false),
            )
            .addWhereClause(
              IdWhereClause.greaterThan(lower: id, includeLower: false),
            );
      } else {
        return query
            .addWhereClause(
              IdWhereClause.greaterThan(lower: id, includeLower: false),
            )
            .addWhereClause(
              IdWhereClause.lessThan(upper: id, includeUpper: false),
            );
      }
    });
  }

  QueryBuilder<ConsentRecordEntity, ConsentRecordEntity, QAfterWhereClause>
      idGreaterThan(Id id, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: id, includeLower: include),
      );
    });
  }

  QueryBuilder<ConsentRecordEntity, ConsentRecordEntity, QAfterWhereClause>
      idLessThan(Id id, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: id, includeUpper: include),
      );
    });
  }

  QueryBuilder<ConsentRecordEntity, ConsentRecordEntity, QAfterWhereClause>
      idBetween(
    Id lowerId,
    Id upperId, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: lowerId,
        includeLower: includeLower,
        upper: upperId,
        includeUpper: includeUpper,
      ));
    });
  }
}

extension ConsentRecordEntityQueryFilter on QueryBuilder<ConsentRecordEntity,
    ConsentRecordEntity, QFilterCondition> {
  QueryBuilder<ConsentRecordEntity, ConsentRecordEntity, QAfterFilterCondition>
      idEqualTo(Id value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<ConsentRecordEntity, ConsentRecordEntity, QAfterFilterCondition>
      idGreaterThan(
    Id value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<ConsentRecordEntity, ConsentRecordEntity, QAfterFilterCondition>
      idLessThan(
    Id value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<ConsentRecordEntity, ConsentRecordEntity, QAfterFilterCondition>
      idBetween(
    Id lower,
    Id upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'id',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<ConsentRecordEntity, ConsentRecordEntity, QAfterFilterCondition>
      sharingDecisionEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'sharingDecision',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ConsentRecordEntity, ConsentRecordEntity, QAfterFilterCondition>
      sharingDecisionGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'sharingDecision',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ConsentRecordEntity, ConsentRecordEntity, QAfterFilterCondition>
      sharingDecisionLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'sharingDecision',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ConsentRecordEntity, ConsentRecordEntity, QAfterFilterCondition>
      sharingDecisionBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'sharingDecision',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ConsentRecordEntity, ConsentRecordEntity, QAfterFilterCondition>
      sharingDecisionStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'sharingDecision',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ConsentRecordEntity, ConsentRecordEntity, QAfterFilterCondition>
      sharingDecisionEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'sharingDecision',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ConsentRecordEntity, ConsentRecordEntity, QAfterFilterCondition>
      sharingDecisionContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'sharingDecision',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ConsentRecordEntity, ConsentRecordEntity, QAfterFilterCondition>
      sharingDecisionMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'sharingDecision',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ConsentRecordEntity, ConsentRecordEntity, QAfterFilterCondition>
      sharingDecisionIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'sharingDecision',
        value: '',
      ));
    });
  }

  QueryBuilder<ConsentRecordEntity, ConsentRecordEntity, QAfterFilterCondition>
      sharingDecisionIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'sharingDecision',
        value: '',
      ));
    });
  }

  QueryBuilder<ConsentRecordEntity, ConsentRecordEntity, QAfterFilterCondition>
      sharingDecisionAtEqualTo(DateTime value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'sharingDecisionAt',
        value: value,
      ));
    });
  }

  QueryBuilder<ConsentRecordEntity, ConsentRecordEntity, QAfterFilterCondition>
      sharingDecisionAtGreaterThan(
    DateTime value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'sharingDecisionAt',
        value: value,
      ));
    });
  }

  QueryBuilder<ConsentRecordEntity, ConsentRecordEntity, QAfterFilterCondition>
      sharingDecisionAtLessThan(
    DateTime value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'sharingDecisionAt',
        value: value,
      ));
    });
  }

  QueryBuilder<ConsentRecordEntity, ConsentRecordEntity, QAfterFilterCondition>
      sharingDecisionAtBetween(
    DateTime lower,
    DateTime upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'sharingDecisionAt',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<ConsentRecordEntity, ConsentRecordEntity, QAfterFilterCondition>
      shownAtEqualTo(DateTime value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'shownAt',
        value: value,
      ));
    });
  }

  QueryBuilder<ConsentRecordEntity, ConsentRecordEntity, QAfterFilterCondition>
      shownAtGreaterThan(
    DateTime value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'shownAt',
        value: value,
      ));
    });
  }

  QueryBuilder<ConsentRecordEntity, ConsentRecordEntity, QAfterFilterCondition>
      shownAtLessThan(
    DateTime value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'shownAt',
        value: value,
      ));
    });
  }

  QueryBuilder<ConsentRecordEntity, ConsentRecordEntity, QAfterFilterCondition>
      shownAtBetween(
    DateTime lower,
    DateTime upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'shownAt',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }
}

extension ConsentRecordEntityQueryObject on QueryBuilder<ConsentRecordEntity,
    ConsentRecordEntity, QFilterCondition> {}

extension ConsentRecordEntityQueryLinks on QueryBuilder<ConsentRecordEntity,
    ConsentRecordEntity, QFilterCondition> {}

extension ConsentRecordEntityQuerySortBy
    on QueryBuilder<ConsentRecordEntity, ConsentRecordEntity, QSortBy> {
  QueryBuilder<ConsentRecordEntity, ConsentRecordEntity, QAfterSortBy>
      sortBySharingDecision() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'sharingDecision', Sort.asc);
    });
  }

  QueryBuilder<ConsentRecordEntity, ConsentRecordEntity, QAfterSortBy>
      sortBySharingDecisionDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'sharingDecision', Sort.desc);
    });
  }

  QueryBuilder<ConsentRecordEntity, ConsentRecordEntity, QAfterSortBy>
      sortBySharingDecisionAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'sharingDecisionAt', Sort.asc);
    });
  }

  QueryBuilder<ConsentRecordEntity, ConsentRecordEntity, QAfterSortBy>
      sortBySharingDecisionAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'sharingDecisionAt', Sort.desc);
    });
  }

  QueryBuilder<ConsentRecordEntity, ConsentRecordEntity, QAfterSortBy>
      sortByShownAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'shownAt', Sort.asc);
    });
  }

  QueryBuilder<ConsentRecordEntity, ConsentRecordEntity, QAfterSortBy>
      sortByShownAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'shownAt', Sort.desc);
    });
  }
}

extension ConsentRecordEntityQuerySortThenBy
    on QueryBuilder<ConsentRecordEntity, ConsentRecordEntity, QSortThenBy> {
  QueryBuilder<ConsentRecordEntity, ConsentRecordEntity, QAfterSortBy>
      thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<ConsentRecordEntity, ConsentRecordEntity, QAfterSortBy>
      thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<ConsentRecordEntity, ConsentRecordEntity, QAfterSortBy>
      thenBySharingDecision() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'sharingDecision', Sort.asc);
    });
  }

  QueryBuilder<ConsentRecordEntity, ConsentRecordEntity, QAfterSortBy>
      thenBySharingDecisionDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'sharingDecision', Sort.desc);
    });
  }

  QueryBuilder<ConsentRecordEntity, ConsentRecordEntity, QAfterSortBy>
      thenBySharingDecisionAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'sharingDecisionAt', Sort.asc);
    });
  }

  QueryBuilder<ConsentRecordEntity, ConsentRecordEntity, QAfterSortBy>
      thenBySharingDecisionAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'sharingDecisionAt', Sort.desc);
    });
  }

  QueryBuilder<ConsentRecordEntity, ConsentRecordEntity, QAfterSortBy>
      thenByShownAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'shownAt', Sort.asc);
    });
  }

  QueryBuilder<ConsentRecordEntity, ConsentRecordEntity, QAfterSortBy>
      thenByShownAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'shownAt', Sort.desc);
    });
  }
}

extension ConsentRecordEntityQueryWhereDistinct
    on QueryBuilder<ConsentRecordEntity, ConsentRecordEntity, QDistinct> {
  QueryBuilder<ConsentRecordEntity, ConsentRecordEntity, QDistinct>
      distinctBySharingDecision({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'sharingDecision',
          caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<ConsentRecordEntity, ConsentRecordEntity, QDistinct>
      distinctBySharingDecisionAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'sharingDecisionAt');
    });
  }

  QueryBuilder<ConsentRecordEntity, ConsentRecordEntity, QDistinct>
      distinctByShownAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'shownAt');
    });
  }
}

extension ConsentRecordEntityQueryProperty
    on QueryBuilder<ConsentRecordEntity, ConsentRecordEntity, QQueryProperty> {
  QueryBuilder<ConsentRecordEntity, int, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<ConsentRecordEntity, String, QQueryOperations>
      sharingDecisionProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'sharingDecision');
    });
  }

  QueryBuilder<ConsentRecordEntity, DateTime, QQueryOperations>
      sharingDecisionAtProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'sharingDecisionAt');
    });
  }

  QueryBuilder<ConsentRecordEntity, DateTime, QQueryOperations>
      shownAtProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'shownAt');
    });
  }
}

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

extension GetExplorationSessionEntityCollection on Isar {
  IsarCollection<ExplorationSessionEntity> get explorationSessionEntitys =>
      this.collection();
}

const ExplorationSessionEntitySchema = CollectionSchema(
  name: r'ExplorationSessionEntity',
  id: 8601217452385096608,
  properties: {
    r'endReason': PropertySchema(
      id: 0,
      name: r'endReason',
      type: IsarType.string,
    ),
    r'endedAt': PropertySchema(
      id: 1,
      name: r'endedAt',
      type: IsarType.dateTime,
    ),
    r'externalId': PropertySchema(
      id: 2,
      name: r'externalId',
      type: IsarType.string,
    ),
    r'startedAt': PropertySchema(
      id: 3,
      name: r'startedAt',
      type: IsarType.dateTime,
    ),
    r'status': PropertySchema(
      id: 4,
      name: r'status',
      type: IsarType.string,
    )
  },
  estimateSize: _explorationSessionEntityEstimateSize,
  serialize: _explorationSessionEntitySerialize,
  deserialize: _explorationSessionEntityDeserialize,
  deserializeProp: _explorationSessionEntityDeserializeProp,
  idName: r'id',
  indexes: {
    r'externalId': IndexSchema(
      id: 8629824136592255998,
      name: r'externalId',
      unique: true,
      replace: true,
      properties: [
        IndexPropertySchema(
          name: r'externalId',
          type: IndexType.hash,
          caseSensitive: true,
        )
      ],
    )
  },
  links: {},
  embeddedSchemas: {},
  getId: _explorationSessionEntityGetId,
  getLinks: _explorationSessionEntityGetLinks,
  attach: _explorationSessionEntityAttach,
  version: '3.4.1',
);

int _explorationSessionEntityEstimateSize(
  ExplorationSessionEntity object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  {
    final value = object.endReason;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  bytesCount += 3 + object.externalId.length * 3;
  bytesCount += 3 + object.status.length * 3;
  return bytesCount;
}

void _explorationSessionEntitySerialize(
  ExplorationSessionEntity object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeString(offsets[0], object.endReason);
  writer.writeDateTime(offsets[1], object.endedAt);
  writer.writeString(offsets[2], object.externalId);
  writer.writeDateTime(offsets[3], object.startedAt);
  writer.writeString(offsets[4], object.status);
}

ExplorationSessionEntity _explorationSessionEntityDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = ExplorationSessionEntity();
  object.endReason = reader.readStringOrNull(offsets[0]);
  object.endedAt = reader.readDateTimeOrNull(offsets[1]);
  object.externalId = reader.readString(offsets[2]);
  object.id = id;
  object.startedAt = reader.readDateTime(offsets[3]);
  object.status = reader.readString(offsets[4]);
  return object;
}

P _explorationSessionEntityDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readStringOrNull(offset)) as P;
    case 1:
      return (reader.readDateTimeOrNull(offset)) as P;
    case 2:
      return (reader.readString(offset)) as P;
    case 3:
      return (reader.readDateTime(offset)) as P;
    case 4:
      return (reader.readString(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

Id _explorationSessionEntityGetId(ExplorationSessionEntity object) {
  return object.id;
}

List<IsarLinkBase<dynamic>> _explorationSessionEntityGetLinks(
    ExplorationSessionEntity object) {
  return [];
}

void _explorationSessionEntityAttach(
    IsarCollection<dynamic> col, Id id, ExplorationSessionEntity object) {
  object.id = id;
}

extension ExplorationSessionEntityByIndex
    on IsarCollection<ExplorationSessionEntity> {
  Future<ExplorationSessionEntity?> getByExternalId(String externalId) {
    return getByIndex(r'externalId', [externalId]);
  }

  ExplorationSessionEntity? getByExternalIdSync(String externalId) {
    return getByIndexSync(r'externalId', [externalId]);
  }

  Future<bool> deleteByExternalId(String externalId) {
    return deleteByIndex(r'externalId', [externalId]);
  }

  bool deleteByExternalIdSync(String externalId) {
    return deleteByIndexSync(r'externalId', [externalId]);
  }

  Future<List<ExplorationSessionEntity?>> getAllByExternalId(
      List<String> externalIdValues) {
    final values = externalIdValues.map((e) => [e]).toList();
    return getAllByIndex(r'externalId', values);
  }

  List<ExplorationSessionEntity?> getAllByExternalIdSync(
      List<String> externalIdValues) {
    final values = externalIdValues.map((e) => [e]).toList();
    return getAllByIndexSync(r'externalId', values);
  }

  Future<int> deleteAllByExternalId(List<String> externalIdValues) {
    final values = externalIdValues.map((e) => [e]).toList();
    return deleteAllByIndex(r'externalId', values);
  }

  int deleteAllByExternalIdSync(List<String> externalIdValues) {
    final values = externalIdValues.map((e) => [e]).toList();
    return deleteAllByIndexSync(r'externalId', values);
  }

  Future<Id> putByExternalId(ExplorationSessionEntity object) {
    return putByIndex(r'externalId', object);
  }

  Id putByExternalIdSync(ExplorationSessionEntity object,
      {bool saveLinks = true}) {
    return putByIndexSync(r'externalId', object, saveLinks: saveLinks);
  }

  Future<List<Id>> putAllByExternalId(List<ExplorationSessionEntity> objects) {
    return putAllByIndex(r'externalId', objects);
  }

  List<Id> putAllByExternalIdSync(List<ExplorationSessionEntity> objects,
      {bool saveLinks = true}) {
    return putAllByIndexSync(r'externalId', objects, saveLinks: saveLinks);
  }
}

extension ExplorationSessionEntityQueryWhereSort on QueryBuilder<
    ExplorationSessionEntity, ExplorationSessionEntity, QWhere> {
  QueryBuilder<ExplorationSessionEntity, ExplorationSessionEntity, QAfterWhere>
      anyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }
}

extension ExplorationSessionEntityQueryWhere on QueryBuilder<
    ExplorationSessionEntity, ExplorationSessionEntity, QWhereClause> {
  QueryBuilder<ExplorationSessionEntity, ExplorationSessionEntity,
      QAfterWhereClause> idEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: id,
        upper: id,
      ));
    });
  }

  QueryBuilder<ExplorationSessionEntity, ExplorationSessionEntity,
      QAfterWhereClause> idNotEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(
              IdWhereClause.lessThan(upper: id, includeUpper: false),
            )
            .addWhereClause(
              IdWhereClause.greaterThan(lower: id, includeLower: false),
            );
      } else {
        return query
            .addWhereClause(
              IdWhereClause.greaterThan(lower: id, includeLower: false),
            )
            .addWhereClause(
              IdWhereClause.lessThan(upper: id, includeUpper: false),
            );
      }
    });
  }

  QueryBuilder<ExplorationSessionEntity, ExplorationSessionEntity,
      QAfterWhereClause> idGreaterThan(Id id, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: id, includeLower: include),
      );
    });
  }

  QueryBuilder<ExplorationSessionEntity, ExplorationSessionEntity,
      QAfterWhereClause> idLessThan(Id id, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: id, includeUpper: include),
      );
    });
  }

  QueryBuilder<ExplorationSessionEntity, ExplorationSessionEntity,
      QAfterWhereClause> idBetween(
    Id lowerId,
    Id upperId, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: lowerId,
        includeLower: includeLower,
        upper: upperId,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<ExplorationSessionEntity, ExplorationSessionEntity,
      QAfterWhereClause> externalIdEqualTo(String externalId) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.equalTo(
        indexName: r'externalId',
        value: [externalId],
      ));
    });
  }

  QueryBuilder<ExplorationSessionEntity, ExplorationSessionEntity,
      QAfterWhereClause> externalIdNotEqualTo(String externalId) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'externalId',
              lower: [],
              upper: [externalId],
              includeUpper: false,
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'externalId',
              lower: [externalId],
              includeLower: false,
              upper: [],
            ));
      } else {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'externalId',
              lower: [externalId],
              includeLower: false,
              upper: [],
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'externalId',
              lower: [],
              upper: [externalId],
              includeUpper: false,
            ));
      }
    });
  }
}

extension ExplorationSessionEntityQueryFilter on QueryBuilder<
    ExplorationSessionEntity, ExplorationSessionEntity, QFilterCondition> {
  QueryBuilder<ExplorationSessionEntity, ExplorationSessionEntity,
      QAfterFilterCondition> endReasonIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'endReason',
      ));
    });
  }

  QueryBuilder<ExplorationSessionEntity, ExplorationSessionEntity,
      QAfterFilterCondition> endReasonIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'endReason',
      ));
    });
  }

  QueryBuilder<ExplorationSessionEntity, ExplorationSessionEntity,
      QAfterFilterCondition> endReasonEqualTo(
    String? value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'endReason',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ExplorationSessionEntity, ExplorationSessionEntity,
      QAfterFilterCondition> endReasonGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'endReason',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ExplorationSessionEntity, ExplorationSessionEntity,
      QAfterFilterCondition> endReasonLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'endReason',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ExplorationSessionEntity, ExplorationSessionEntity,
      QAfterFilterCondition> endReasonBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'endReason',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ExplorationSessionEntity, ExplorationSessionEntity,
      QAfterFilterCondition> endReasonStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'endReason',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ExplorationSessionEntity, ExplorationSessionEntity,
      QAfterFilterCondition> endReasonEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'endReason',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ExplorationSessionEntity, ExplorationSessionEntity,
          QAfterFilterCondition>
      endReasonContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'endReason',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ExplorationSessionEntity, ExplorationSessionEntity,
          QAfterFilterCondition>
      endReasonMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'endReason',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ExplorationSessionEntity, ExplorationSessionEntity,
      QAfterFilterCondition> endReasonIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'endReason',
        value: '',
      ));
    });
  }

  QueryBuilder<ExplorationSessionEntity, ExplorationSessionEntity,
      QAfterFilterCondition> endReasonIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'endReason',
        value: '',
      ));
    });
  }

  QueryBuilder<ExplorationSessionEntity, ExplorationSessionEntity,
      QAfterFilterCondition> endedAtIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'endedAt',
      ));
    });
  }

  QueryBuilder<ExplorationSessionEntity, ExplorationSessionEntity,
      QAfterFilterCondition> endedAtIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'endedAt',
      ));
    });
  }

  QueryBuilder<ExplorationSessionEntity, ExplorationSessionEntity,
      QAfterFilterCondition> endedAtEqualTo(DateTime? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'endedAt',
        value: value,
      ));
    });
  }

  QueryBuilder<ExplorationSessionEntity, ExplorationSessionEntity,
      QAfterFilterCondition> endedAtGreaterThan(
    DateTime? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'endedAt',
        value: value,
      ));
    });
  }

  QueryBuilder<ExplorationSessionEntity, ExplorationSessionEntity,
      QAfterFilterCondition> endedAtLessThan(
    DateTime? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'endedAt',
        value: value,
      ));
    });
  }

  QueryBuilder<ExplorationSessionEntity, ExplorationSessionEntity,
      QAfterFilterCondition> endedAtBetween(
    DateTime? lower,
    DateTime? upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'endedAt',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<ExplorationSessionEntity, ExplorationSessionEntity,
      QAfterFilterCondition> externalIdEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'externalId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ExplorationSessionEntity, ExplorationSessionEntity,
      QAfterFilterCondition> externalIdGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'externalId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ExplorationSessionEntity, ExplorationSessionEntity,
      QAfterFilterCondition> externalIdLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'externalId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ExplorationSessionEntity, ExplorationSessionEntity,
      QAfterFilterCondition> externalIdBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'externalId',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ExplorationSessionEntity, ExplorationSessionEntity,
      QAfterFilterCondition> externalIdStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'externalId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ExplorationSessionEntity, ExplorationSessionEntity,
      QAfterFilterCondition> externalIdEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'externalId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ExplorationSessionEntity, ExplorationSessionEntity,
          QAfterFilterCondition>
      externalIdContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'externalId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ExplorationSessionEntity, ExplorationSessionEntity,
          QAfterFilterCondition>
      externalIdMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'externalId',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ExplorationSessionEntity, ExplorationSessionEntity,
      QAfterFilterCondition> externalIdIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'externalId',
        value: '',
      ));
    });
  }

  QueryBuilder<ExplorationSessionEntity, ExplorationSessionEntity,
      QAfterFilterCondition> externalIdIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'externalId',
        value: '',
      ));
    });
  }

  QueryBuilder<ExplorationSessionEntity, ExplorationSessionEntity,
      QAfterFilterCondition> idEqualTo(Id value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<ExplorationSessionEntity, ExplorationSessionEntity,
      QAfterFilterCondition> idGreaterThan(
    Id value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<ExplorationSessionEntity, ExplorationSessionEntity,
      QAfterFilterCondition> idLessThan(
    Id value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<ExplorationSessionEntity, ExplorationSessionEntity,
      QAfterFilterCondition> idBetween(
    Id lower,
    Id upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'id',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<ExplorationSessionEntity, ExplorationSessionEntity,
      QAfterFilterCondition> startedAtEqualTo(DateTime value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'startedAt',
        value: value,
      ));
    });
  }

  QueryBuilder<ExplorationSessionEntity, ExplorationSessionEntity,
      QAfterFilterCondition> startedAtGreaterThan(
    DateTime value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'startedAt',
        value: value,
      ));
    });
  }

  QueryBuilder<ExplorationSessionEntity, ExplorationSessionEntity,
      QAfterFilterCondition> startedAtLessThan(
    DateTime value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'startedAt',
        value: value,
      ));
    });
  }

  QueryBuilder<ExplorationSessionEntity, ExplorationSessionEntity,
      QAfterFilterCondition> startedAtBetween(
    DateTime lower,
    DateTime upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'startedAt',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<ExplorationSessionEntity, ExplorationSessionEntity,
      QAfterFilterCondition> statusEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'status',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ExplorationSessionEntity, ExplorationSessionEntity,
      QAfterFilterCondition> statusGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'status',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ExplorationSessionEntity, ExplorationSessionEntity,
      QAfterFilterCondition> statusLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'status',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ExplorationSessionEntity, ExplorationSessionEntity,
      QAfterFilterCondition> statusBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'status',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ExplorationSessionEntity, ExplorationSessionEntity,
      QAfterFilterCondition> statusStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'status',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ExplorationSessionEntity, ExplorationSessionEntity,
      QAfterFilterCondition> statusEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'status',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ExplorationSessionEntity, ExplorationSessionEntity,
          QAfterFilterCondition>
      statusContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'status',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ExplorationSessionEntity, ExplorationSessionEntity,
          QAfterFilterCondition>
      statusMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'status',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ExplorationSessionEntity, ExplorationSessionEntity,
      QAfterFilterCondition> statusIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'status',
        value: '',
      ));
    });
  }

  QueryBuilder<ExplorationSessionEntity, ExplorationSessionEntity,
      QAfterFilterCondition> statusIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'status',
        value: '',
      ));
    });
  }
}

extension ExplorationSessionEntityQueryObject on QueryBuilder<
    ExplorationSessionEntity, ExplorationSessionEntity, QFilterCondition> {}

extension ExplorationSessionEntityQueryLinks on QueryBuilder<
    ExplorationSessionEntity, ExplorationSessionEntity, QFilterCondition> {}

extension ExplorationSessionEntityQuerySortBy on QueryBuilder<
    ExplorationSessionEntity, ExplorationSessionEntity, QSortBy> {
  QueryBuilder<ExplorationSessionEntity, ExplorationSessionEntity, QAfterSortBy>
      sortByEndReason() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'endReason', Sort.asc);
    });
  }

  QueryBuilder<ExplorationSessionEntity, ExplorationSessionEntity, QAfterSortBy>
      sortByEndReasonDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'endReason', Sort.desc);
    });
  }

  QueryBuilder<ExplorationSessionEntity, ExplorationSessionEntity, QAfterSortBy>
      sortByEndedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'endedAt', Sort.asc);
    });
  }

  QueryBuilder<ExplorationSessionEntity, ExplorationSessionEntity, QAfterSortBy>
      sortByEndedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'endedAt', Sort.desc);
    });
  }

  QueryBuilder<ExplorationSessionEntity, ExplorationSessionEntity, QAfterSortBy>
      sortByExternalId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'externalId', Sort.asc);
    });
  }

  QueryBuilder<ExplorationSessionEntity, ExplorationSessionEntity, QAfterSortBy>
      sortByExternalIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'externalId', Sort.desc);
    });
  }

  QueryBuilder<ExplorationSessionEntity, ExplorationSessionEntity, QAfterSortBy>
      sortByStartedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'startedAt', Sort.asc);
    });
  }

  QueryBuilder<ExplorationSessionEntity, ExplorationSessionEntity, QAfterSortBy>
      sortByStartedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'startedAt', Sort.desc);
    });
  }

  QueryBuilder<ExplorationSessionEntity, ExplorationSessionEntity, QAfterSortBy>
      sortByStatus() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'status', Sort.asc);
    });
  }

  QueryBuilder<ExplorationSessionEntity, ExplorationSessionEntity, QAfterSortBy>
      sortByStatusDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'status', Sort.desc);
    });
  }
}

extension ExplorationSessionEntityQuerySortThenBy on QueryBuilder<
    ExplorationSessionEntity, ExplorationSessionEntity, QSortThenBy> {
  QueryBuilder<ExplorationSessionEntity, ExplorationSessionEntity, QAfterSortBy>
      thenByEndReason() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'endReason', Sort.asc);
    });
  }

  QueryBuilder<ExplorationSessionEntity, ExplorationSessionEntity, QAfterSortBy>
      thenByEndReasonDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'endReason', Sort.desc);
    });
  }

  QueryBuilder<ExplorationSessionEntity, ExplorationSessionEntity, QAfterSortBy>
      thenByEndedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'endedAt', Sort.asc);
    });
  }

  QueryBuilder<ExplorationSessionEntity, ExplorationSessionEntity, QAfterSortBy>
      thenByEndedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'endedAt', Sort.desc);
    });
  }

  QueryBuilder<ExplorationSessionEntity, ExplorationSessionEntity, QAfterSortBy>
      thenByExternalId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'externalId', Sort.asc);
    });
  }

  QueryBuilder<ExplorationSessionEntity, ExplorationSessionEntity, QAfterSortBy>
      thenByExternalIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'externalId', Sort.desc);
    });
  }

  QueryBuilder<ExplorationSessionEntity, ExplorationSessionEntity, QAfterSortBy>
      thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<ExplorationSessionEntity, ExplorationSessionEntity, QAfterSortBy>
      thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<ExplorationSessionEntity, ExplorationSessionEntity, QAfterSortBy>
      thenByStartedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'startedAt', Sort.asc);
    });
  }

  QueryBuilder<ExplorationSessionEntity, ExplorationSessionEntity, QAfterSortBy>
      thenByStartedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'startedAt', Sort.desc);
    });
  }

  QueryBuilder<ExplorationSessionEntity, ExplorationSessionEntity, QAfterSortBy>
      thenByStatus() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'status', Sort.asc);
    });
  }

  QueryBuilder<ExplorationSessionEntity, ExplorationSessionEntity, QAfterSortBy>
      thenByStatusDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'status', Sort.desc);
    });
  }
}

extension ExplorationSessionEntityQueryWhereDistinct on QueryBuilder<
    ExplorationSessionEntity, ExplorationSessionEntity, QDistinct> {
  QueryBuilder<ExplorationSessionEntity, ExplorationSessionEntity, QDistinct>
      distinctByEndReason({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'endReason', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<ExplorationSessionEntity, ExplorationSessionEntity, QDistinct>
      distinctByEndedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'endedAt');
    });
  }

  QueryBuilder<ExplorationSessionEntity, ExplorationSessionEntity, QDistinct>
      distinctByExternalId({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'externalId', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<ExplorationSessionEntity, ExplorationSessionEntity, QDistinct>
      distinctByStartedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'startedAt');
    });
  }

  QueryBuilder<ExplorationSessionEntity, ExplorationSessionEntity, QDistinct>
      distinctByStatus({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'status', caseSensitive: caseSensitive);
    });
  }
}

extension ExplorationSessionEntityQueryProperty on QueryBuilder<
    ExplorationSessionEntity, ExplorationSessionEntity, QQueryProperty> {
  QueryBuilder<ExplorationSessionEntity, int, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<ExplorationSessionEntity, String?, QQueryOperations>
      endReasonProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'endReason');
    });
  }

  QueryBuilder<ExplorationSessionEntity, DateTime?, QQueryOperations>
      endedAtProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'endedAt');
    });
  }

  QueryBuilder<ExplorationSessionEntity, String, QQueryOperations>
      externalIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'externalId');
    });
  }

  QueryBuilder<ExplorationSessionEntity, DateTime, QQueryOperations>
      startedAtProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'startedAt');
    });
  }

  QueryBuilder<ExplorationSessionEntity, String, QQueryOperations>
      statusProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'status');
    });
  }
}

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

extension GetTrackingStateEntityCollection on Isar {
  IsarCollection<TrackingStateEntity> get trackingStateEntitys =>
      this.collection();
}

const TrackingStateEntitySchema = CollectionSchema(
  name: r'TrackingStateEntity',
  id: 2789485726739906045,
  properties: {
    r'cipherText': PropertySchema(
      id: 0,
      name: r'cipherText',
      type: IsarType.longList,
    ),
    r'keyVersion': PropertySchema(
      id: 1,
      name: r'keyVersion',
      type: IsarType.long,
    ),
    r'mac': PropertySchema(
      id: 2,
      name: r'mac',
      type: IsarType.longList,
    ),
    r'nonce': PropertySchema(
      id: 3,
      name: r'nonce',
      type: IsarType.longList,
    ),
    r'sessionId': PropertySchema(
      id: 4,
      name: r'sessionId',
      type: IsarType.string,
    )
  },
  estimateSize: _trackingStateEntityEstimateSize,
  serialize: _trackingStateEntitySerialize,
  deserialize: _trackingStateEntityDeserialize,
  deserializeProp: _trackingStateEntityDeserializeProp,
  idName: r'id',
  indexes: {
    r'sessionId': IndexSchema(
      id: 6949518585047923839,
      name: r'sessionId',
      unique: true,
      replace: true,
      properties: [
        IndexPropertySchema(
          name: r'sessionId',
          type: IndexType.hash,
          caseSensitive: true,
        )
      ],
    )
  },
  links: {},
  embeddedSchemas: {},
  getId: _trackingStateEntityGetId,
  getLinks: _trackingStateEntityGetLinks,
  attach: _trackingStateEntityAttach,
  version: '3.4.1',
);

int _trackingStateEntityEstimateSize(
  TrackingStateEntity object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  bytesCount += 3 + object.cipherText.length * 8;
  bytesCount += 3 + object.mac.length * 8;
  bytesCount += 3 + object.nonce.length * 8;
  bytesCount += 3 + object.sessionId.length * 3;
  return bytesCount;
}

void _trackingStateEntitySerialize(
  TrackingStateEntity object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeLongList(offsets[0], object.cipherText);
  writer.writeLong(offsets[1], object.keyVersion);
  writer.writeLongList(offsets[2], object.mac);
  writer.writeLongList(offsets[3], object.nonce);
  writer.writeString(offsets[4], object.sessionId);
}

TrackingStateEntity _trackingStateEntityDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = TrackingStateEntity();
  object.cipherText = reader.readLongList(offsets[0]) ?? [];
  object.id = id;
  object.keyVersion = reader.readLong(offsets[1]);
  object.mac = reader.readLongList(offsets[2]) ?? [];
  object.nonce = reader.readLongList(offsets[3]) ?? [];
  object.sessionId = reader.readString(offsets[4]);
  return object;
}

P _trackingStateEntityDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readLongList(offset) ?? []) as P;
    case 1:
      return (reader.readLong(offset)) as P;
    case 2:
      return (reader.readLongList(offset) ?? []) as P;
    case 3:
      return (reader.readLongList(offset) ?? []) as P;
    case 4:
      return (reader.readString(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

Id _trackingStateEntityGetId(TrackingStateEntity object) {
  return object.id;
}

List<IsarLinkBase<dynamic>> _trackingStateEntityGetLinks(
    TrackingStateEntity object) {
  return [];
}

void _trackingStateEntityAttach(
    IsarCollection<dynamic> col, Id id, TrackingStateEntity object) {
  object.id = id;
}

extension TrackingStateEntityByIndex on IsarCollection<TrackingStateEntity> {
  Future<TrackingStateEntity?> getBySessionId(String sessionId) {
    return getByIndex(r'sessionId', [sessionId]);
  }

  TrackingStateEntity? getBySessionIdSync(String sessionId) {
    return getByIndexSync(r'sessionId', [sessionId]);
  }

  Future<bool> deleteBySessionId(String sessionId) {
    return deleteByIndex(r'sessionId', [sessionId]);
  }

  bool deleteBySessionIdSync(String sessionId) {
    return deleteByIndexSync(r'sessionId', [sessionId]);
  }

  Future<List<TrackingStateEntity?>> getAllBySessionId(
      List<String> sessionIdValues) {
    final values = sessionIdValues.map((e) => [e]).toList();
    return getAllByIndex(r'sessionId', values);
  }

  List<TrackingStateEntity?> getAllBySessionIdSync(
      List<String> sessionIdValues) {
    final values = sessionIdValues.map((e) => [e]).toList();
    return getAllByIndexSync(r'sessionId', values);
  }

  Future<int> deleteAllBySessionId(List<String> sessionIdValues) {
    final values = sessionIdValues.map((e) => [e]).toList();
    return deleteAllByIndex(r'sessionId', values);
  }

  int deleteAllBySessionIdSync(List<String> sessionIdValues) {
    final values = sessionIdValues.map((e) => [e]).toList();
    return deleteAllByIndexSync(r'sessionId', values);
  }

  Future<Id> putBySessionId(TrackingStateEntity object) {
    return putByIndex(r'sessionId', object);
  }

  Id putBySessionIdSync(TrackingStateEntity object, {bool saveLinks = true}) {
    return putByIndexSync(r'sessionId', object, saveLinks: saveLinks);
  }

  Future<List<Id>> putAllBySessionId(List<TrackingStateEntity> objects) {
    return putAllByIndex(r'sessionId', objects);
  }

  List<Id> putAllBySessionIdSync(List<TrackingStateEntity> objects,
      {bool saveLinks = true}) {
    return putAllByIndexSync(r'sessionId', objects, saveLinks: saveLinks);
  }
}

extension TrackingStateEntityQueryWhereSort
    on QueryBuilder<TrackingStateEntity, TrackingStateEntity, QWhere> {
  QueryBuilder<TrackingStateEntity, TrackingStateEntity, QAfterWhere> anyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }
}

extension TrackingStateEntityQueryWhere
    on QueryBuilder<TrackingStateEntity, TrackingStateEntity, QWhereClause> {
  QueryBuilder<TrackingStateEntity, TrackingStateEntity, QAfterWhereClause>
      idEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: id,
        upper: id,
      ));
    });
  }

  QueryBuilder<TrackingStateEntity, TrackingStateEntity, QAfterWhereClause>
      idNotEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(
              IdWhereClause.lessThan(upper: id, includeUpper: false),
            )
            .addWhereClause(
              IdWhereClause.greaterThan(lower: id, includeLower: false),
            );
      } else {
        return query
            .addWhereClause(
              IdWhereClause.greaterThan(lower: id, includeLower: false),
            )
            .addWhereClause(
              IdWhereClause.lessThan(upper: id, includeUpper: false),
            );
      }
    });
  }

  QueryBuilder<TrackingStateEntity, TrackingStateEntity, QAfterWhereClause>
      idGreaterThan(Id id, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: id, includeLower: include),
      );
    });
  }

  QueryBuilder<TrackingStateEntity, TrackingStateEntity, QAfterWhereClause>
      idLessThan(Id id, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: id, includeUpper: include),
      );
    });
  }

  QueryBuilder<TrackingStateEntity, TrackingStateEntity, QAfterWhereClause>
      idBetween(
    Id lowerId,
    Id upperId, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: lowerId,
        includeLower: includeLower,
        upper: upperId,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<TrackingStateEntity, TrackingStateEntity, QAfterWhereClause>
      sessionIdEqualTo(String sessionId) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.equalTo(
        indexName: r'sessionId',
        value: [sessionId],
      ));
    });
  }

  QueryBuilder<TrackingStateEntity, TrackingStateEntity, QAfterWhereClause>
      sessionIdNotEqualTo(String sessionId) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'sessionId',
              lower: [],
              upper: [sessionId],
              includeUpper: false,
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'sessionId',
              lower: [sessionId],
              includeLower: false,
              upper: [],
            ));
      } else {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'sessionId',
              lower: [sessionId],
              includeLower: false,
              upper: [],
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'sessionId',
              lower: [],
              upper: [sessionId],
              includeUpper: false,
            ));
      }
    });
  }
}

extension TrackingStateEntityQueryFilter on QueryBuilder<TrackingStateEntity,
    TrackingStateEntity, QFilterCondition> {
  QueryBuilder<TrackingStateEntity, TrackingStateEntity, QAfterFilterCondition>
      cipherTextElementEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'cipherText',
        value: value,
      ));
    });
  }

  QueryBuilder<TrackingStateEntity, TrackingStateEntity, QAfterFilterCondition>
      cipherTextElementGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'cipherText',
        value: value,
      ));
    });
  }

  QueryBuilder<TrackingStateEntity, TrackingStateEntity, QAfterFilterCondition>
      cipherTextElementLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'cipherText',
        value: value,
      ));
    });
  }

  QueryBuilder<TrackingStateEntity, TrackingStateEntity, QAfterFilterCondition>
      cipherTextElementBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'cipherText',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<TrackingStateEntity, TrackingStateEntity, QAfterFilterCondition>
      cipherTextLengthEqualTo(int length) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'cipherText',
        length,
        true,
        length,
        true,
      );
    });
  }

  QueryBuilder<TrackingStateEntity, TrackingStateEntity, QAfterFilterCondition>
      cipherTextIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'cipherText',
        0,
        true,
        0,
        true,
      );
    });
  }

  QueryBuilder<TrackingStateEntity, TrackingStateEntity, QAfterFilterCondition>
      cipherTextIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'cipherText',
        0,
        false,
        999999,
        true,
      );
    });
  }

  QueryBuilder<TrackingStateEntity, TrackingStateEntity, QAfterFilterCondition>
      cipherTextLengthLessThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'cipherText',
        0,
        true,
        length,
        include,
      );
    });
  }

  QueryBuilder<TrackingStateEntity, TrackingStateEntity, QAfterFilterCondition>
      cipherTextLengthGreaterThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'cipherText',
        length,
        include,
        999999,
        true,
      );
    });
  }

  QueryBuilder<TrackingStateEntity, TrackingStateEntity, QAfterFilterCondition>
      cipherTextLengthBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'cipherText',
        lower,
        includeLower,
        upper,
        includeUpper,
      );
    });
  }

  QueryBuilder<TrackingStateEntity, TrackingStateEntity, QAfterFilterCondition>
      idEqualTo(Id value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<TrackingStateEntity, TrackingStateEntity, QAfterFilterCondition>
      idGreaterThan(
    Id value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<TrackingStateEntity, TrackingStateEntity, QAfterFilterCondition>
      idLessThan(
    Id value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<TrackingStateEntity, TrackingStateEntity, QAfterFilterCondition>
      idBetween(
    Id lower,
    Id upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'id',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<TrackingStateEntity, TrackingStateEntity, QAfterFilterCondition>
      keyVersionEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'keyVersion',
        value: value,
      ));
    });
  }

  QueryBuilder<TrackingStateEntity, TrackingStateEntity, QAfterFilterCondition>
      keyVersionGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'keyVersion',
        value: value,
      ));
    });
  }

  QueryBuilder<TrackingStateEntity, TrackingStateEntity, QAfterFilterCondition>
      keyVersionLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'keyVersion',
        value: value,
      ));
    });
  }

  QueryBuilder<TrackingStateEntity, TrackingStateEntity, QAfterFilterCondition>
      keyVersionBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'keyVersion',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<TrackingStateEntity, TrackingStateEntity, QAfterFilterCondition>
      macElementEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'mac',
        value: value,
      ));
    });
  }

  QueryBuilder<TrackingStateEntity, TrackingStateEntity, QAfterFilterCondition>
      macElementGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'mac',
        value: value,
      ));
    });
  }

  QueryBuilder<TrackingStateEntity, TrackingStateEntity, QAfterFilterCondition>
      macElementLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'mac',
        value: value,
      ));
    });
  }

  QueryBuilder<TrackingStateEntity, TrackingStateEntity, QAfterFilterCondition>
      macElementBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'mac',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<TrackingStateEntity, TrackingStateEntity, QAfterFilterCondition>
      macLengthEqualTo(int length) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'mac',
        length,
        true,
        length,
        true,
      );
    });
  }

  QueryBuilder<TrackingStateEntity, TrackingStateEntity, QAfterFilterCondition>
      macIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'mac',
        0,
        true,
        0,
        true,
      );
    });
  }

  QueryBuilder<TrackingStateEntity, TrackingStateEntity, QAfterFilterCondition>
      macIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'mac',
        0,
        false,
        999999,
        true,
      );
    });
  }

  QueryBuilder<TrackingStateEntity, TrackingStateEntity, QAfterFilterCondition>
      macLengthLessThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'mac',
        0,
        true,
        length,
        include,
      );
    });
  }

  QueryBuilder<TrackingStateEntity, TrackingStateEntity, QAfterFilterCondition>
      macLengthGreaterThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'mac',
        length,
        include,
        999999,
        true,
      );
    });
  }

  QueryBuilder<TrackingStateEntity, TrackingStateEntity, QAfterFilterCondition>
      macLengthBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'mac',
        lower,
        includeLower,
        upper,
        includeUpper,
      );
    });
  }

  QueryBuilder<TrackingStateEntity, TrackingStateEntity, QAfterFilterCondition>
      nonceElementEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'nonce',
        value: value,
      ));
    });
  }

  QueryBuilder<TrackingStateEntity, TrackingStateEntity, QAfterFilterCondition>
      nonceElementGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'nonce',
        value: value,
      ));
    });
  }

  QueryBuilder<TrackingStateEntity, TrackingStateEntity, QAfterFilterCondition>
      nonceElementLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'nonce',
        value: value,
      ));
    });
  }

  QueryBuilder<TrackingStateEntity, TrackingStateEntity, QAfterFilterCondition>
      nonceElementBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'nonce',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<TrackingStateEntity, TrackingStateEntity, QAfterFilterCondition>
      nonceLengthEqualTo(int length) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'nonce',
        length,
        true,
        length,
        true,
      );
    });
  }

  QueryBuilder<TrackingStateEntity, TrackingStateEntity, QAfterFilterCondition>
      nonceIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'nonce',
        0,
        true,
        0,
        true,
      );
    });
  }

  QueryBuilder<TrackingStateEntity, TrackingStateEntity, QAfterFilterCondition>
      nonceIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'nonce',
        0,
        false,
        999999,
        true,
      );
    });
  }

  QueryBuilder<TrackingStateEntity, TrackingStateEntity, QAfterFilterCondition>
      nonceLengthLessThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'nonce',
        0,
        true,
        length,
        include,
      );
    });
  }

  QueryBuilder<TrackingStateEntity, TrackingStateEntity, QAfterFilterCondition>
      nonceLengthGreaterThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'nonce',
        length,
        include,
        999999,
        true,
      );
    });
  }

  QueryBuilder<TrackingStateEntity, TrackingStateEntity, QAfterFilterCondition>
      nonceLengthBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'nonce',
        lower,
        includeLower,
        upper,
        includeUpper,
      );
    });
  }

  QueryBuilder<TrackingStateEntity, TrackingStateEntity, QAfterFilterCondition>
      sessionIdEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'sessionId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TrackingStateEntity, TrackingStateEntity, QAfterFilterCondition>
      sessionIdGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'sessionId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TrackingStateEntity, TrackingStateEntity, QAfterFilterCondition>
      sessionIdLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'sessionId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TrackingStateEntity, TrackingStateEntity, QAfterFilterCondition>
      sessionIdBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'sessionId',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TrackingStateEntity, TrackingStateEntity, QAfterFilterCondition>
      sessionIdStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'sessionId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TrackingStateEntity, TrackingStateEntity, QAfterFilterCondition>
      sessionIdEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'sessionId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TrackingStateEntity, TrackingStateEntity, QAfterFilterCondition>
      sessionIdContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'sessionId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TrackingStateEntity, TrackingStateEntity, QAfterFilterCondition>
      sessionIdMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'sessionId',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TrackingStateEntity, TrackingStateEntity, QAfterFilterCondition>
      sessionIdIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'sessionId',
        value: '',
      ));
    });
  }

  QueryBuilder<TrackingStateEntity, TrackingStateEntity, QAfterFilterCondition>
      sessionIdIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'sessionId',
        value: '',
      ));
    });
  }
}

extension TrackingStateEntityQueryObject on QueryBuilder<TrackingStateEntity,
    TrackingStateEntity, QFilterCondition> {}

extension TrackingStateEntityQueryLinks on QueryBuilder<TrackingStateEntity,
    TrackingStateEntity, QFilterCondition> {}

extension TrackingStateEntityQuerySortBy
    on QueryBuilder<TrackingStateEntity, TrackingStateEntity, QSortBy> {
  QueryBuilder<TrackingStateEntity, TrackingStateEntity, QAfterSortBy>
      sortByKeyVersion() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'keyVersion', Sort.asc);
    });
  }

  QueryBuilder<TrackingStateEntity, TrackingStateEntity, QAfterSortBy>
      sortByKeyVersionDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'keyVersion', Sort.desc);
    });
  }

  QueryBuilder<TrackingStateEntity, TrackingStateEntity, QAfterSortBy>
      sortBySessionId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'sessionId', Sort.asc);
    });
  }

  QueryBuilder<TrackingStateEntity, TrackingStateEntity, QAfterSortBy>
      sortBySessionIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'sessionId', Sort.desc);
    });
  }
}

extension TrackingStateEntityQuerySortThenBy
    on QueryBuilder<TrackingStateEntity, TrackingStateEntity, QSortThenBy> {
  QueryBuilder<TrackingStateEntity, TrackingStateEntity, QAfterSortBy>
      thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<TrackingStateEntity, TrackingStateEntity, QAfterSortBy>
      thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<TrackingStateEntity, TrackingStateEntity, QAfterSortBy>
      thenByKeyVersion() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'keyVersion', Sort.asc);
    });
  }

  QueryBuilder<TrackingStateEntity, TrackingStateEntity, QAfterSortBy>
      thenByKeyVersionDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'keyVersion', Sort.desc);
    });
  }

  QueryBuilder<TrackingStateEntity, TrackingStateEntity, QAfterSortBy>
      thenBySessionId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'sessionId', Sort.asc);
    });
  }

  QueryBuilder<TrackingStateEntity, TrackingStateEntity, QAfterSortBy>
      thenBySessionIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'sessionId', Sort.desc);
    });
  }
}

extension TrackingStateEntityQueryWhereDistinct
    on QueryBuilder<TrackingStateEntity, TrackingStateEntity, QDistinct> {
  QueryBuilder<TrackingStateEntity, TrackingStateEntity, QDistinct>
      distinctByCipherText() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'cipherText');
    });
  }

  QueryBuilder<TrackingStateEntity, TrackingStateEntity, QDistinct>
      distinctByKeyVersion() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'keyVersion');
    });
  }

  QueryBuilder<TrackingStateEntity, TrackingStateEntity, QDistinct>
      distinctByMac() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'mac');
    });
  }

  QueryBuilder<TrackingStateEntity, TrackingStateEntity, QDistinct>
      distinctByNonce() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'nonce');
    });
  }

  QueryBuilder<TrackingStateEntity, TrackingStateEntity, QDistinct>
      distinctBySessionId({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'sessionId', caseSensitive: caseSensitive);
    });
  }
}

extension TrackingStateEntityQueryProperty
    on QueryBuilder<TrackingStateEntity, TrackingStateEntity, QQueryProperty> {
  QueryBuilder<TrackingStateEntity, int, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<TrackingStateEntity, List<int>, QQueryOperations>
      cipherTextProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'cipherText');
    });
  }

  QueryBuilder<TrackingStateEntity, int, QQueryOperations>
      keyVersionProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'keyVersion');
    });
  }

  QueryBuilder<TrackingStateEntity, List<int>, QQueryOperations> macProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'mac');
    });
  }

  QueryBuilder<TrackingStateEntity, List<int>, QQueryOperations>
      nonceProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'nonce');
    });
  }

  QueryBuilder<TrackingStateEntity, String, QQueryOperations>
      sessionIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'sessionId');
    });
  }
}

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

extension GetProcessedLocationEntityCollection on Isar {
  IsarCollection<ProcessedLocationEntity> get processedLocationEntitys =>
      this.collection();
}

const ProcessedLocationEntitySchema = CollectionSchema(
  name: r'ProcessedLocationEntity',
  id: 5918293694885599379,
  properties: {
    r'cipherText': PropertySchema(
      id: 0,
      name: r'cipherText',
      type: IsarType.longList,
    ),
    r'duplicateKey': PropertySchema(
      id: 1,
      name: r'duplicateKey',
      type: IsarType.string,
    ),
    r'keyVersion': PropertySchema(
      id: 2,
      name: r'keyVersion',
      type: IsarType.long,
    ),
    r'mac': PropertySchema(
      id: 3,
      name: r'mac',
      type: IsarType.longList,
    ),
    r'nonce': PropertySchema(
      id: 4,
      name: r'nonce',
      type: IsarType.longList,
    ),
    r'sessionId': PropertySchema(
      id: 5,
      name: r'sessionId',
      type: IsarType.string,
    )
  },
  estimateSize: _processedLocationEntityEstimateSize,
  serialize: _processedLocationEntitySerialize,
  deserialize: _processedLocationEntityDeserialize,
  deserializeProp: _processedLocationEntityDeserializeProp,
  idName: r'id',
  indexes: {
    r'duplicateKey': IndexSchema(
      id: -5804261141559731136,
      name: r'duplicateKey',
      unique: true,
      replace: true,
      properties: [
        IndexPropertySchema(
          name: r'duplicateKey',
          type: IndexType.hash,
          caseSensitive: true,
        )
      ],
    )
  },
  links: {},
  embeddedSchemas: {},
  getId: _processedLocationEntityGetId,
  getLinks: _processedLocationEntityGetLinks,
  attach: _processedLocationEntityAttach,
  version: '3.4.1',
);

int _processedLocationEntityEstimateSize(
  ProcessedLocationEntity object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  bytesCount += 3 + object.cipherText.length * 8;
  bytesCount += 3 + object.duplicateKey.length * 3;
  bytesCount += 3 + object.mac.length * 8;
  bytesCount += 3 + object.nonce.length * 8;
  bytesCount += 3 + object.sessionId.length * 3;
  return bytesCount;
}

void _processedLocationEntitySerialize(
  ProcessedLocationEntity object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeLongList(offsets[0], object.cipherText);
  writer.writeString(offsets[1], object.duplicateKey);
  writer.writeLong(offsets[2], object.keyVersion);
  writer.writeLongList(offsets[3], object.mac);
  writer.writeLongList(offsets[4], object.nonce);
  writer.writeString(offsets[5], object.sessionId);
}

ProcessedLocationEntity _processedLocationEntityDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = ProcessedLocationEntity();
  object.cipherText = reader.readLongList(offsets[0]) ?? [];
  object.duplicateKey = reader.readString(offsets[1]);
  object.id = id;
  object.keyVersion = reader.readLong(offsets[2]);
  object.mac = reader.readLongList(offsets[3]) ?? [];
  object.nonce = reader.readLongList(offsets[4]) ?? [];
  object.sessionId = reader.readString(offsets[5]);
  return object;
}

P _processedLocationEntityDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readLongList(offset) ?? []) as P;
    case 1:
      return (reader.readString(offset)) as P;
    case 2:
      return (reader.readLong(offset)) as P;
    case 3:
      return (reader.readLongList(offset) ?? []) as P;
    case 4:
      return (reader.readLongList(offset) ?? []) as P;
    case 5:
      return (reader.readString(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

Id _processedLocationEntityGetId(ProcessedLocationEntity object) {
  return object.id;
}

List<IsarLinkBase<dynamic>> _processedLocationEntityGetLinks(
    ProcessedLocationEntity object) {
  return [];
}

void _processedLocationEntityAttach(
    IsarCollection<dynamic> col, Id id, ProcessedLocationEntity object) {
  object.id = id;
}

extension ProcessedLocationEntityByIndex
    on IsarCollection<ProcessedLocationEntity> {
  Future<ProcessedLocationEntity?> getByDuplicateKey(String duplicateKey) {
    return getByIndex(r'duplicateKey', [duplicateKey]);
  }

  ProcessedLocationEntity? getByDuplicateKeySync(String duplicateKey) {
    return getByIndexSync(r'duplicateKey', [duplicateKey]);
  }

  Future<bool> deleteByDuplicateKey(String duplicateKey) {
    return deleteByIndex(r'duplicateKey', [duplicateKey]);
  }

  bool deleteByDuplicateKeySync(String duplicateKey) {
    return deleteByIndexSync(r'duplicateKey', [duplicateKey]);
  }

  Future<List<ProcessedLocationEntity?>> getAllByDuplicateKey(
      List<String> duplicateKeyValues) {
    final values = duplicateKeyValues.map((e) => [e]).toList();
    return getAllByIndex(r'duplicateKey', values);
  }

  List<ProcessedLocationEntity?> getAllByDuplicateKeySync(
      List<String> duplicateKeyValues) {
    final values = duplicateKeyValues.map((e) => [e]).toList();
    return getAllByIndexSync(r'duplicateKey', values);
  }

  Future<int> deleteAllByDuplicateKey(List<String> duplicateKeyValues) {
    final values = duplicateKeyValues.map((e) => [e]).toList();
    return deleteAllByIndex(r'duplicateKey', values);
  }

  int deleteAllByDuplicateKeySync(List<String> duplicateKeyValues) {
    final values = duplicateKeyValues.map((e) => [e]).toList();
    return deleteAllByIndexSync(r'duplicateKey', values);
  }

  Future<Id> putByDuplicateKey(ProcessedLocationEntity object) {
    return putByIndex(r'duplicateKey', object);
  }

  Id putByDuplicateKeySync(ProcessedLocationEntity object,
      {bool saveLinks = true}) {
    return putByIndexSync(r'duplicateKey', object, saveLinks: saveLinks);
  }

  Future<List<Id>> putAllByDuplicateKey(List<ProcessedLocationEntity> objects) {
    return putAllByIndex(r'duplicateKey', objects);
  }

  List<Id> putAllByDuplicateKeySync(List<ProcessedLocationEntity> objects,
      {bool saveLinks = true}) {
    return putAllByIndexSync(r'duplicateKey', objects, saveLinks: saveLinks);
  }
}

extension ProcessedLocationEntityQueryWhereSort
    on QueryBuilder<ProcessedLocationEntity, ProcessedLocationEntity, QWhere> {
  QueryBuilder<ProcessedLocationEntity, ProcessedLocationEntity, QAfterWhere>
      anyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }
}

extension ProcessedLocationEntityQueryWhere on QueryBuilder<
    ProcessedLocationEntity, ProcessedLocationEntity, QWhereClause> {
  QueryBuilder<ProcessedLocationEntity, ProcessedLocationEntity,
      QAfterWhereClause> idEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: id,
        upper: id,
      ));
    });
  }

  QueryBuilder<ProcessedLocationEntity, ProcessedLocationEntity,
      QAfterWhereClause> idNotEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(
              IdWhereClause.lessThan(upper: id, includeUpper: false),
            )
            .addWhereClause(
              IdWhereClause.greaterThan(lower: id, includeLower: false),
            );
      } else {
        return query
            .addWhereClause(
              IdWhereClause.greaterThan(lower: id, includeLower: false),
            )
            .addWhereClause(
              IdWhereClause.lessThan(upper: id, includeUpper: false),
            );
      }
    });
  }

  QueryBuilder<ProcessedLocationEntity, ProcessedLocationEntity,
      QAfterWhereClause> idGreaterThan(Id id, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: id, includeLower: include),
      );
    });
  }

  QueryBuilder<ProcessedLocationEntity, ProcessedLocationEntity,
      QAfterWhereClause> idLessThan(Id id, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: id, includeUpper: include),
      );
    });
  }

  QueryBuilder<ProcessedLocationEntity, ProcessedLocationEntity,
      QAfterWhereClause> idBetween(
    Id lowerId,
    Id upperId, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: lowerId,
        includeLower: includeLower,
        upper: upperId,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<ProcessedLocationEntity, ProcessedLocationEntity,
      QAfterWhereClause> duplicateKeyEqualTo(String duplicateKey) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.equalTo(
        indexName: r'duplicateKey',
        value: [duplicateKey],
      ));
    });
  }

  QueryBuilder<ProcessedLocationEntity, ProcessedLocationEntity,
      QAfterWhereClause> duplicateKeyNotEqualTo(String duplicateKey) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'duplicateKey',
              lower: [],
              upper: [duplicateKey],
              includeUpper: false,
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'duplicateKey',
              lower: [duplicateKey],
              includeLower: false,
              upper: [],
            ));
      } else {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'duplicateKey',
              lower: [duplicateKey],
              includeLower: false,
              upper: [],
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'duplicateKey',
              lower: [],
              upper: [duplicateKey],
              includeUpper: false,
            ));
      }
    });
  }
}

extension ProcessedLocationEntityQueryFilter on QueryBuilder<
    ProcessedLocationEntity, ProcessedLocationEntity, QFilterCondition> {
  QueryBuilder<ProcessedLocationEntity, ProcessedLocationEntity,
      QAfterFilterCondition> cipherTextElementEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'cipherText',
        value: value,
      ));
    });
  }

  QueryBuilder<ProcessedLocationEntity, ProcessedLocationEntity,
      QAfterFilterCondition> cipherTextElementGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'cipherText',
        value: value,
      ));
    });
  }

  QueryBuilder<ProcessedLocationEntity, ProcessedLocationEntity,
      QAfterFilterCondition> cipherTextElementLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'cipherText',
        value: value,
      ));
    });
  }

  QueryBuilder<ProcessedLocationEntity, ProcessedLocationEntity,
      QAfterFilterCondition> cipherTextElementBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'cipherText',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<ProcessedLocationEntity, ProcessedLocationEntity,
      QAfterFilterCondition> cipherTextLengthEqualTo(int length) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'cipherText',
        length,
        true,
        length,
        true,
      );
    });
  }

  QueryBuilder<ProcessedLocationEntity, ProcessedLocationEntity,
      QAfterFilterCondition> cipherTextIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'cipherText',
        0,
        true,
        0,
        true,
      );
    });
  }

  QueryBuilder<ProcessedLocationEntity, ProcessedLocationEntity,
      QAfterFilterCondition> cipherTextIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'cipherText',
        0,
        false,
        999999,
        true,
      );
    });
  }

  QueryBuilder<ProcessedLocationEntity, ProcessedLocationEntity,
      QAfterFilterCondition> cipherTextLengthLessThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'cipherText',
        0,
        true,
        length,
        include,
      );
    });
  }

  QueryBuilder<ProcessedLocationEntity, ProcessedLocationEntity,
      QAfterFilterCondition> cipherTextLengthGreaterThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'cipherText',
        length,
        include,
        999999,
        true,
      );
    });
  }

  QueryBuilder<ProcessedLocationEntity, ProcessedLocationEntity,
      QAfterFilterCondition> cipherTextLengthBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'cipherText',
        lower,
        includeLower,
        upper,
        includeUpper,
      );
    });
  }

  QueryBuilder<ProcessedLocationEntity, ProcessedLocationEntity,
      QAfterFilterCondition> duplicateKeyEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'duplicateKey',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ProcessedLocationEntity, ProcessedLocationEntity,
      QAfterFilterCondition> duplicateKeyGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'duplicateKey',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ProcessedLocationEntity, ProcessedLocationEntity,
      QAfterFilterCondition> duplicateKeyLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'duplicateKey',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ProcessedLocationEntity, ProcessedLocationEntity,
      QAfterFilterCondition> duplicateKeyBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'duplicateKey',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ProcessedLocationEntity, ProcessedLocationEntity,
      QAfterFilterCondition> duplicateKeyStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'duplicateKey',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ProcessedLocationEntity, ProcessedLocationEntity,
      QAfterFilterCondition> duplicateKeyEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'duplicateKey',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ProcessedLocationEntity, ProcessedLocationEntity,
          QAfterFilterCondition>
      duplicateKeyContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'duplicateKey',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ProcessedLocationEntity, ProcessedLocationEntity,
          QAfterFilterCondition>
      duplicateKeyMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'duplicateKey',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ProcessedLocationEntity, ProcessedLocationEntity,
      QAfterFilterCondition> duplicateKeyIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'duplicateKey',
        value: '',
      ));
    });
  }

  QueryBuilder<ProcessedLocationEntity, ProcessedLocationEntity,
      QAfterFilterCondition> duplicateKeyIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'duplicateKey',
        value: '',
      ));
    });
  }

  QueryBuilder<ProcessedLocationEntity, ProcessedLocationEntity,
      QAfterFilterCondition> idEqualTo(Id value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<ProcessedLocationEntity, ProcessedLocationEntity,
      QAfterFilterCondition> idGreaterThan(
    Id value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<ProcessedLocationEntity, ProcessedLocationEntity,
      QAfterFilterCondition> idLessThan(
    Id value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<ProcessedLocationEntity, ProcessedLocationEntity,
      QAfterFilterCondition> idBetween(
    Id lower,
    Id upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'id',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<ProcessedLocationEntity, ProcessedLocationEntity,
      QAfterFilterCondition> keyVersionEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'keyVersion',
        value: value,
      ));
    });
  }

  QueryBuilder<ProcessedLocationEntity, ProcessedLocationEntity,
      QAfterFilterCondition> keyVersionGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'keyVersion',
        value: value,
      ));
    });
  }

  QueryBuilder<ProcessedLocationEntity, ProcessedLocationEntity,
      QAfterFilterCondition> keyVersionLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'keyVersion',
        value: value,
      ));
    });
  }

  QueryBuilder<ProcessedLocationEntity, ProcessedLocationEntity,
      QAfterFilterCondition> keyVersionBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'keyVersion',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<ProcessedLocationEntity, ProcessedLocationEntity,
      QAfterFilterCondition> macElementEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'mac',
        value: value,
      ));
    });
  }

  QueryBuilder<ProcessedLocationEntity, ProcessedLocationEntity,
      QAfterFilterCondition> macElementGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'mac',
        value: value,
      ));
    });
  }

  QueryBuilder<ProcessedLocationEntity, ProcessedLocationEntity,
      QAfterFilterCondition> macElementLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'mac',
        value: value,
      ));
    });
  }

  QueryBuilder<ProcessedLocationEntity, ProcessedLocationEntity,
      QAfterFilterCondition> macElementBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'mac',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<ProcessedLocationEntity, ProcessedLocationEntity,
      QAfterFilterCondition> macLengthEqualTo(int length) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'mac',
        length,
        true,
        length,
        true,
      );
    });
  }

  QueryBuilder<ProcessedLocationEntity, ProcessedLocationEntity,
      QAfterFilterCondition> macIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'mac',
        0,
        true,
        0,
        true,
      );
    });
  }

  QueryBuilder<ProcessedLocationEntity, ProcessedLocationEntity,
      QAfterFilterCondition> macIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'mac',
        0,
        false,
        999999,
        true,
      );
    });
  }

  QueryBuilder<ProcessedLocationEntity, ProcessedLocationEntity,
      QAfterFilterCondition> macLengthLessThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'mac',
        0,
        true,
        length,
        include,
      );
    });
  }

  QueryBuilder<ProcessedLocationEntity, ProcessedLocationEntity,
      QAfterFilterCondition> macLengthGreaterThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'mac',
        length,
        include,
        999999,
        true,
      );
    });
  }

  QueryBuilder<ProcessedLocationEntity, ProcessedLocationEntity,
      QAfterFilterCondition> macLengthBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'mac',
        lower,
        includeLower,
        upper,
        includeUpper,
      );
    });
  }

  QueryBuilder<ProcessedLocationEntity, ProcessedLocationEntity,
      QAfterFilterCondition> nonceElementEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'nonce',
        value: value,
      ));
    });
  }

  QueryBuilder<ProcessedLocationEntity, ProcessedLocationEntity,
      QAfterFilterCondition> nonceElementGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'nonce',
        value: value,
      ));
    });
  }

  QueryBuilder<ProcessedLocationEntity, ProcessedLocationEntity,
      QAfterFilterCondition> nonceElementLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'nonce',
        value: value,
      ));
    });
  }

  QueryBuilder<ProcessedLocationEntity, ProcessedLocationEntity,
      QAfterFilterCondition> nonceElementBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'nonce',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<ProcessedLocationEntity, ProcessedLocationEntity,
      QAfterFilterCondition> nonceLengthEqualTo(int length) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'nonce',
        length,
        true,
        length,
        true,
      );
    });
  }

  QueryBuilder<ProcessedLocationEntity, ProcessedLocationEntity,
      QAfterFilterCondition> nonceIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'nonce',
        0,
        true,
        0,
        true,
      );
    });
  }

  QueryBuilder<ProcessedLocationEntity, ProcessedLocationEntity,
      QAfterFilterCondition> nonceIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'nonce',
        0,
        false,
        999999,
        true,
      );
    });
  }

  QueryBuilder<ProcessedLocationEntity, ProcessedLocationEntity,
      QAfterFilterCondition> nonceLengthLessThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'nonce',
        0,
        true,
        length,
        include,
      );
    });
  }

  QueryBuilder<ProcessedLocationEntity, ProcessedLocationEntity,
      QAfterFilterCondition> nonceLengthGreaterThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'nonce',
        length,
        include,
        999999,
        true,
      );
    });
  }

  QueryBuilder<ProcessedLocationEntity, ProcessedLocationEntity,
      QAfterFilterCondition> nonceLengthBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'nonce',
        lower,
        includeLower,
        upper,
        includeUpper,
      );
    });
  }

  QueryBuilder<ProcessedLocationEntity, ProcessedLocationEntity,
      QAfterFilterCondition> sessionIdEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'sessionId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ProcessedLocationEntity, ProcessedLocationEntity,
      QAfterFilterCondition> sessionIdGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'sessionId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ProcessedLocationEntity, ProcessedLocationEntity,
      QAfterFilterCondition> sessionIdLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'sessionId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ProcessedLocationEntity, ProcessedLocationEntity,
      QAfterFilterCondition> sessionIdBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'sessionId',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ProcessedLocationEntity, ProcessedLocationEntity,
      QAfterFilterCondition> sessionIdStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'sessionId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ProcessedLocationEntity, ProcessedLocationEntity,
      QAfterFilterCondition> sessionIdEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'sessionId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ProcessedLocationEntity, ProcessedLocationEntity,
          QAfterFilterCondition>
      sessionIdContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'sessionId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ProcessedLocationEntity, ProcessedLocationEntity,
          QAfterFilterCondition>
      sessionIdMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'sessionId',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ProcessedLocationEntity, ProcessedLocationEntity,
      QAfterFilterCondition> sessionIdIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'sessionId',
        value: '',
      ));
    });
  }

  QueryBuilder<ProcessedLocationEntity, ProcessedLocationEntity,
      QAfterFilterCondition> sessionIdIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'sessionId',
        value: '',
      ));
    });
  }
}

extension ProcessedLocationEntityQueryObject on QueryBuilder<
    ProcessedLocationEntity, ProcessedLocationEntity, QFilterCondition> {}

extension ProcessedLocationEntityQueryLinks on QueryBuilder<
    ProcessedLocationEntity, ProcessedLocationEntity, QFilterCondition> {}

extension ProcessedLocationEntityQuerySortBy
    on QueryBuilder<ProcessedLocationEntity, ProcessedLocationEntity, QSortBy> {
  QueryBuilder<ProcessedLocationEntity, ProcessedLocationEntity, QAfterSortBy>
      sortByDuplicateKey() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'duplicateKey', Sort.asc);
    });
  }

  QueryBuilder<ProcessedLocationEntity, ProcessedLocationEntity, QAfterSortBy>
      sortByDuplicateKeyDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'duplicateKey', Sort.desc);
    });
  }

  QueryBuilder<ProcessedLocationEntity, ProcessedLocationEntity, QAfterSortBy>
      sortByKeyVersion() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'keyVersion', Sort.asc);
    });
  }

  QueryBuilder<ProcessedLocationEntity, ProcessedLocationEntity, QAfterSortBy>
      sortByKeyVersionDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'keyVersion', Sort.desc);
    });
  }

  QueryBuilder<ProcessedLocationEntity, ProcessedLocationEntity, QAfterSortBy>
      sortBySessionId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'sessionId', Sort.asc);
    });
  }

  QueryBuilder<ProcessedLocationEntity, ProcessedLocationEntity, QAfterSortBy>
      sortBySessionIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'sessionId', Sort.desc);
    });
  }
}

extension ProcessedLocationEntityQuerySortThenBy on QueryBuilder<
    ProcessedLocationEntity, ProcessedLocationEntity, QSortThenBy> {
  QueryBuilder<ProcessedLocationEntity, ProcessedLocationEntity, QAfterSortBy>
      thenByDuplicateKey() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'duplicateKey', Sort.asc);
    });
  }

  QueryBuilder<ProcessedLocationEntity, ProcessedLocationEntity, QAfterSortBy>
      thenByDuplicateKeyDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'duplicateKey', Sort.desc);
    });
  }

  QueryBuilder<ProcessedLocationEntity, ProcessedLocationEntity, QAfterSortBy>
      thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<ProcessedLocationEntity, ProcessedLocationEntity, QAfterSortBy>
      thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<ProcessedLocationEntity, ProcessedLocationEntity, QAfterSortBy>
      thenByKeyVersion() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'keyVersion', Sort.asc);
    });
  }

  QueryBuilder<ProcessedLocationEntity, ProcessedLocationEntity, QAfterSortBy>
      thenByKeyVersionDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'keyVersion', Sort.desc);
    });
  }

  QueryBuilder<ProcessedLocationEntity, ProcessedLocationEntity, QAfterSortBy>
      thenBySessionId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'sessionId', Sort.asc);
    });
  }

  QueryBuilder<ProcessedLocationEntity, ProcessedLocationEntity, QAfterSortBy>
      thenBySessionIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'sessionId', Sort.desc);
    });
  }
}

extension ProcessedLocationEntityQueryWhereDistinct on QueryBuilder<
    ProcessedLocationEntity, ProcessedLocationEntity, QDistinct> {
  QueryBuilder<ProcessedLocationEntity, ProcessedLocationEntity, QDistinct>
      distinctByCipherText() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'cipherText');
    });
  }

  QueryBuilder<ProcessedLocationEntity, ProcessedLocationEntity, QDistinct>
      distinctByDuplicateKey({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'duplicateKey', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<ProcessedLocationEntity, ProcessedLocationEntity, QDistinct>
      distinctByKeyVersion() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'keyVersion');
    });
  }

  QueryBuilder<ProcessedLocationEntity, ProcessedLocationEntity, QDistinct>
      distinctByMac() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'mac');
    });
  }

  QueryBuilder<ProcessedLocationEntity, ProcessedLocationEntity, QDistinct>
      distinctByNonce() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'nonce');
    });
  }

  QueryBuilder<ProcessedLocationEntity, ProcessedLocationEntity, QDistinct>
      distinctBySessionId({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'sessionId', caseSensitive: caseSensitive);
    });
  }
}

extension ProcessedLocationEntityQueryProperty on QueryBuilder<
    ProcessedLocationEntity, ProcessedLocationEntity, QQueryProperty> {
  QueryBuilder<ProcessedLocationEntity, int, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<ProcessedLocationEntity, List<int>, QQueryOperations>
      cipherTextProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'cipherText');
    });
  }

  QueryBuilder<ProcessedLocationEntity, String, QQueryOperations>
      duplicateKeyProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'duplicateKey');
    });
  }

  QueryBuilder<ProcessedLocationEntity, int, QQueryOperations>
      keyVersionProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'keyVersion');
    });
  }

  QueryBuilder<ProcessedLocationEntity, List<int>, QQueryOperations>
      macProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'mac');
    });
  }

  QueryBuilder<ProcessedLocationEntity, List<int>, QQueryOperations>
      nonceProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'nonce');
    });
  }

  QueryBuilder<ProcessedLocationEntity, String, QQueryOperations>
      sessionIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'sessionId');
    });
  }
}

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

extension GetTerritoryDiscoveryEntityCollection on Isar {
  IsarCollection<TerritoryDiscoveryEntity> get territoryDiscoveryEntitys =>
      this.collection();
}

const TerritoryDiscoveryEntitySchema = CollectionSchema(
  name: r'TerritoryDiscoveryEntity',
  id: -2396109366575210987,
  properties: {
    r'cellId': PropertySchema(
      id: 0,
      name: r'cellId',
      type: IsarType.string,
    ),
    r'discoveredAt': PropertySchema(
      id: 1,
      name: r'discoveredAt',
      type: IsarType.dateTime,
    )
  },
  estimateSize: _territoryDiscoveryEntityEstimateSize,
  serialize: _territoryDiscoveryEntitySerialize,
  deserialize: _territoryDiscoveryEntityDeserialize,
  deserializeProp: _territoryDiscoveryEntityDeserializeProp,
  idName: r'id',
  indexes: {
    r'cellId': IndexSchema(
      id: 1582567076174338017,
      name: r'cellId',
      unique: true,
      replace: true,
      properties: [
        IndexPropertySchema(
          name: r'cellId',
          type: IndexType.hash,
          caseSensitive: true,
        )
      ],
    )
  },
  links: {},
  embeddedSchemas: {},
  getId: _territoryDiscoveryEntityGetId,
  getLinks: _territoryDiscoveryEntityGetLinks,
  attach: _territoryDiscoveryEntityAttach,
  version: '3.4.1',
);

int _territoryDiscoveryEntityEstimateSize(
  TerritoryDiscoveryEntity object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  bytesCount += 3 + object.cellId.length * 3;
  return bytesCount;
}

void _territoryDiscoveryEntitySerialize(
  TerritoryDiscoveryEntity object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeString(offsets[0], object.cellId);
  writer.writeDateTime(offsets[1], object.discoveredAt);
}

TerritoryDiscoveryEntity _territoryDiscoveryEntityDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = TerritoryDiscoveryEntity();
  object.cellId = reader.readString(offsets[0]);
  object.discoveredAt = reader.readDateTime(offsets[1]);
  object.id = id;
  return object;
}

P _territoryDiscoveryEntityDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readString(offset)) as P;
    case 1:
      return (reader.readDateTime(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

Id _territoryDiscoveryEntityGetId(TerritoryDiscoveryEntity object) {
  return object.id;
}

List<IsarLinkBase<dynamic>> _territoryDiscoveryEntityGetLinks(
    TerritoryDiscoveryEntity object) {
  return [];
}

void _territoryDiscoveryEntityAttach(
    IsarCollection<dynamic> col, Id id, TerritoryDiscoveryEntity object) {
  object.id = id;
}

extension TerritoryDiscoveryEntityByIndex
    on IsarCollection<TerritoryDiscoveryEntity> {
  Future<TerritoryDiscoveryEntity?> getByCellId(String cellId) {
    return getByIndex(r'cellId', [cellId]);
  }

  TerritoryDiscoveryEntity? getByCellIdSync(String cellId) {
    return getByIndexSync(r'cellId', [cellId]);
  }

  Future<bool> deleteByCellId(String cellId) {
    return deleteByIndex(r'cellId', [cellId]);
  }

  bool deleteByCellIdSync(String cellId) {
    return deleteByIndexSync(r'cellId', [cellId]);
  }

  Future<List<TerritoryDiscoveryEntity?>> getAllByCellId(
      List<String> cellIdValues) {
    final values = cellIdValues.map((e) => [e]).toList();
    return getAllByIndex(r'cellId', values);
  }

  List<TerritoryDiscoveryEntity?> getAllByCellIdSync(
      List<String> cellIdValues) {
    final values = cellIdValues.map((e) => [e]).toList();
    return getAllByIndexSync(r'cellId', values);
  }

  Future<int> deleteAllByCellId(List<String> cellIdValues) {
    final values = cellIdValues.map((e) => [e]).toList();
    return deleteAllByIndex(r'cellId', values);
  }

  int deleteAllByCellIdSync(List<String> cellIdValues) {
    final values = cellIdValues.map((e) => [e]).toList();
    return deleteAllByIndexSync(r'cellId', values);
  }

  Future<Id> putByCellId(TerritoryDiscoveryEntity object) {
    return putByIndex(r'cellId', object);
  }

  Id putByCellIdSync(TerritoryDiscoveryEntity object, {bool saveLinks = true}) {
    return putByIndexSync(r'cellId', object, saveLinks: saveLinks);
  }

  Future<List<Id>> putAllByCellId(List<TerritoryDiscoveryEntity> objects) {
    return putAllByIndex(r'cellId', objects);
  }

  List<Id> putAllByCellIdSync(List<TerritoryDiscoveryEntity> objects,
      {bool saveLinks = true}) {
    return putAllByIndexSync(r'cellId', objects, saveLinks: saveLinks);
  }
}

extension TerritoryDiscoveryEntityQueryWhereSort on QueryBuilder<
    TerritoryDiscoveryEntity, TerritoryDiscoveryEntity, QWhere> {
  QueryBuilder<TerritoryDiscoveryEntity, TerritoryDiscoveryEntity, QAfterWhere>
      anyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }
}

extension TerritoryDiscoveryEntityQueryWhere on QueryBuilder<
    TerritoryDiscoveryEntity, TerritoryDiscoveryEntity, QWhereClause> {
  QueryBuilder<TerritoryDiscoveryEntity, TerritoryDiscoveryEntity,
      QAfterWhereClause> idEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: id,
        upper: id,
      ));
    });
  }

  QueryBuilder<TerritoryDiscoveryEntity, TerritoryDiscoveryEntity,
      QAfterWhereClause> idNotEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(
              IdWhereClause.lessThan(upper: id, includeUpper: false),
            )
            .addWhereClause(
              IdWhereClause.greaterThan(lower: id, includeLower: false),
            );
      } else {
        return query
            .addWhereClause(
              IdWhereClause.greaterThan(lower: id, includeLower: false),
            )
            .addWhereClause(
              IdWhereClause.lessThan(upper: id, includeUpper: false),
            );
      }
    });
  }

  QueryBuilder<TerritoryDiscoveryEntity, TerritoryDiscoveryEntity,
      QAfterWhereClause> idGreaterThan(Id id, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: id, includeLower: include),
      );
    });
  }

  QueryBuilder<TerritoryDiscoveryEntity, TerritoryDiscoveryEntity,
      QAfterWhereClause> idLessThan(Id id, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: id, includeUpper: include),
      );
    });
  }

  QueryBuilder<TerritoryDiscoveryEntity, TerritoryDiscoveryEntity,
      QAfterWhereClause> idBetween(
    Id lowerId,
    Id upperId, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: lowerId,
        includeLower: includeLower,
        upper: upperId,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<TerritoryDiscoveryEntity, TerritoryDiscoveryEntity,
      QAfterWhereClause> cellIdEqualTo(String cellId) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.equalTo(
        indexName: r'cellId',
        value: [cellId],
      ));
    });
  }

  QueryBuilder<TerritoryDiscoveryEntity, TerritoryDiscoveryEntity,
      QAfterWhereClause> cellIdNotEqualTo(String cellId) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'cellId',
              lower: [],
              upper: [cellId],
              includeUpper: false,
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'cellId',
              lower: [cellId],
              includeLower: false,
              upper: [],
            ));
      } else {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'cellId',
              lower: [cellId],
              includeLower: false,
              upper: [],
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'cellId',
              lower: [],
              upper: [cellId],
              includeUpper: false,
            ));
      }
    });
  }
}

extension TerritoryDiscoveryEntityQueryFilter on QueryBuilder<
    TerritoryDiscoveryEntity, TerritoryDiscoveryEntity, QFilterCondition> {
  QueryBuilder<TerritoryDiscoveryEntity, TerritoryDiscoveryEntity,
      QAfterFilterCondition> cellIdEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'cellId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TerritoryDiscoveryEntity, TerritoryDiscoveryEntity,
      QAfterFilterCondition> cellIdGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'cellId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TerritoryDiscoveryEntity, TerritoryDiscoveryEntity,
      QAfterFilterCondition> cellIdLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'cellId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TerritoryDiscoveryEntity, TerritoryDiscoveryEntity,
      QAfterFilterCondition> cellIdBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'cellId',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TerritoryDiscoveryEntity, TerritoryDiscoveryEntity,
      QAfterFilterCondition> cellIdStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'cellId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TerritoryDiscoveryEntity, TerritoryDiscoveryEntity,
      QAfterFilterCondition> cellIdEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'cellId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TerritoryDiscoveryEntity, TerritoryDiscoveryEntity,
          QAfterFilterCondition>
      cellIdContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'cellId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TerritoryDiscoveryEntity, TerritoryDiscoveryEntity,
          QAfterFilterCondition>
      cellIdMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'cellId',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TerritoryDiscoveryEntity, TerritoryDiscoveryEntity,
      QAfterFilterCondition> cellIdIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'cellId',
        value: '',
      ));
    });
  }

  QueryBuilder<TerritoryDiscoveryEntity, TerritoryDiscoveryEntity,
      QAfterFilterCondition> cellIdIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'cellId',
        value: '',
      ));
    });
  }

  QueryBuilder<TerritoryDiscoveryEntity, TerritoryDiscoveryEntity,
      QAfterFilterCondition> discoveredAtEqualTo(DateTime value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'discoveredAt',
        value: value,
      ));
    });
  }

  QueryBuilder<TerritoryDiscoveryEntity, TerritoryDiscoveryEntity,
      QAfterFilterCondition> discoveredAtGreaterThan(
    DateTime value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'discoveredAt',
        value: value,
      ));
    });
  }

  QueryBuilder<TerritoryDiscoveryEntity, TerritoryDiscoveryEntity,
      QAfterFilterCondition> discoveredAtLessThan(
    DateTime value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'discoveredAt',
        value: value,
      ));
    });
  }

  QueryBuilder<TerritoryDiscoveryEntity, TerritoryDiscoveryEntity,
      QAfterFilterCondition> discoveredAtBetween(
    DateTime lower,
    DateTime upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'discoveredAt',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<TerritoryDiscoveryEntity, TerritoryDiscoveryEntity,
      QAfterFilterCondition> idEqualTo(Id value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<TerritoryDiscoveryEntity, TerritoryDiscoveryEntity,
      QAfterFilterCondition> idGreaterThan(
    Id value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<TerritoryDiscoveryEntity, TerritoryDiscoveryEntity,
      QAfterFilterCondition> idLessThan(
    Id value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<TerritoryDiscoveryEntity, TerritoryDiscoveryEntity,
      QAfterFilterCondition> idBetween(
    Id lower,
    Id upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'id',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }
}

extension TerritoryDiscoveryEntityQueryObject on QueryBuilder<
    TerritoryDiscoveryEntity, TerritoryDiscoveryEntity, QFilterCondition> {}

extension TerritoryDiscoveryEntityQueryLinks on QueryBuilder<
    TerritoryDiscoveryEntity, TerritoryDiscoveryEntity, QFilterCondition> {}

extension TerritoryDiscoveryEntityQuerySortBy on QueryBuilder<
    TerritoryDiscoveryEntity, TerritoryDiscoveryEntity, QSortBy> {
  QueryBuilder<TerritoryDiscoveryEntity, TerritoryDiscoveryEntity, QAfterSortBy>
      sortByCellId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'cellId', Sort.asc);
    });
  }

  QueryBuilder<TerritoryDiscoveryEntity, TerritoryDiscoveryEntity, QAfterSortBy>
      sortByCellIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'cellId', Sort.desc);
    });
  }

  QueryBuilder<TerritoryDiscoveryEntity, TerritoryDiscoveryEntity, QAfterSortBy>
      sortByDiscoveredAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'discoveredAt', Sort.asc);
    });
  }

  QueryBuilder<TerritoryDiscoveryEntity, TerritoryDiscoveryEntity, QAfterSortBy>
      sortByDiscoveredAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'discoveredAt', Sort.desc);
    });
  }
}

extension TerritoryDiscoveryEntityQuerySortThenBy on QueryBuilder<
    TerritoryDiscoveryEntity, TerritoryDiscoveryEntity, QSortThenBy> {
  QueryBuilder<TerritoryDiscoveryEntity, TerritoryDiscoveryEntity, QAfterSortBy>
      thenByCellId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'cellId', Sort.asc);
    });
  }

  QueryBuilder<TerritoryDiscoveryEntity, TerritoryDiscoveryEntity, QAfterSortBy>
      thenByCellIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'cellId', Sort.desc);
    });
  }

  QueryBuilder<TerritoryDiscoveryEntity, TerritoryDiscoveryEntity, QAfterSortBy>
      thenByDiscoveredAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'discoveredAt', Sort.asc);
    });
  }

  QueryBuilder<TerritoryDiscoveryEntity, TerritoryDiscoveryEntity, QAfterSortBy>
      thenByDiscoveredAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'discoveredAt', Sort.desc);
    });
  }

  QueryBuilder<TerritoryDiscoveryEntity, TerritoryDiscoveryEntity, QAfterSortBy>
      thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<TerritoryDiscoveryEntity, TerritoryDiscoveryEntity, QAfterSortBy>
      thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }
}

extension TerritoryDiscoveryEntityQueryWhereDistinct on QueryBuilder<
    TerritoryDiscoveryEntity, TerritoryDiscoveryEntity, QDistinct> {
  QueryBuilder<TerritoryDiscoveryEntity, TerritoryDiscoveryEntity, QDistinct>
      distinctByCellId({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'cellId', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<TerritoryDiscoveryEntity, TerritoryDiscoveryEntity, QDistinct>
      distinctByDiscoveredAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'discoveredAt');
    });
  }
}

extension TerritoryDiscoveryEntityQueryProperty on QueryBuilder<
    TerritoryDiscoveryEntity, TerritoryDiscoveryEntity, QQueryProperty> {
  QueryBuilder<TerritoryDiscoveryEntity, int, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<TerritoryDiscoveryEntity, String, QQueryOperations>
      cellIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'cellId');
    });
  }

  QueryBuilder<TerritoryDiscoveryEntity, DateTime, QQueryOperations>
      discoveredAtProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'discoveredAt');
    });
  }
}

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

extension GetJourneyStageEntityCollection on Isar {
  IsarCollection<JourneyStageEntity> get journeyStageEntitys =>
      this.collection();
}

const JourneyStageEntitySchema = CollectionSchema(
  name: r'JourneyStageEntity',
  id: -2693727173753508649,
  properties: {
    r'ordinal': PropertySchema(
      id: 0,
      name: r'ordinal',
      type: IsarType.long,
    ),
    r'requiredProgress': PropertySchema(
      id: 1,
      name: r'requiredProgress',
      type: IsarType.long,
    ),
    r'stageId': PropertySchema(
      id: 2,
      name: r'stageId',
      type: IsarType.string,
    )
  },
  estimateSize: _journeyStageEntityEstimateSize,
  serialize: _journeyStageEntitySerialize,
  deserialize: _journeyStageEntityDeserialize,
  deserializeProp: _journeyStageEntityDeserializeProp,
  idName: r'id',
  indexes: {
    r'stageId': IndexSchema(
      id: 3732964728969366230,
      name: r'stageId',
      unique: true,
      replace: true,
      properties: [
        IndexPropertySchema(
          name: r'stageId',
          type: IndexType.hash,
          caseSensitive: true,
        )
      ],
    ),
    r'ordinal': IndexSchema(
      id: -8402712707119853872,
      name: r'ordinal',
      unique: true,
      replace: true,
      properties: [
        IndexPropertySchema(
          name: r'ordinal',
          type: IndexType.value,
          caseSensitive: false,
        )
      ],
    )
  },
  links: {},
  embeddedSchemas: {},
  getId: _journeyStageEntityGetId,
  getLinks: _journeyStageEntityGetLinks,
  attach: _journeyStageEntityAttach,
  version: '3.4.1',
);

int _journeyStageEntityEstimateSize(
  JourneyStageEntity object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  bytesCount += 3 + object.stageId.length * 3;
  return bytesCount;
}

void _journeyStageEntitySerialize(
  JourneyStageEntity object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeLong(offsets[0], object.ordinal);
  writer.writeLong(offsets[1], object.requiredProgress);
  writer.writeString(offsets[2], object.stageId);
}

JourneyStageEntity _journeyStageEntityDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = JourneyStageEntity();
  object.id = id;
  object.ordinal = reader.readLong(offsets[0]);
  object.requiredProgress = reader.readLong(offsets[1]);
  object.stageId = reader.readString(offsets[2]);
  return object;
}

P _journeyStageEntityDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readLong(offset)) as P;
    case 1:
      return (reader.readLong(offset)) as P;
    case 2:
      return (reader.readString(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

Id _journeyStageEntityGetId(JourneyStageEntity object) {
  return object.id;
}

List<IsarLinkBase<dynamic>> _journeyStageEntityGetLinks(
    JourneyStageEntity object) {
  return [];
}

void _journeyStageEntityAttach(
    IsarCollection<dynamic> col, Id id, JourneyStageEntity object) {
  object.id = id;
}

extension JourneyStageEntityByIndex on IsarCollection<JourneyStageEntity> {
  Future<JourneyStageEntity?> getByStageId(String stageId) {
    return getByIndex(r'stageId', [stageId]);
  }

  JourneyStageEntity? getByStageIdSync(String stageId) {
    return getByIndexSync(r'stageId', [stageId]);
  }

  Future<bool> deleteByStageId(String stageId) {
    return deleteByIndex(r'stageId', [stageId]);
  }

  bool deleteByStageIdSync(String stageId) {
    return deleteByIndexSync(r'stageId', [stageId]);
  }

  Future<List<JourneyStageEntity?>> getAllByStageId(
      List<String> stageIdValues) {
    final values = stageIdValues.map((e) => [e]).toList();
    return getAllByIndex(r'stageId', values);
  }

  List<JourneyStageEntity?> getAllByStageIdSync(List<String> stageIdValues) {
    final values = stageIdValues.map((e) => [e]).toList();
    return getAllByIndexSync(r'stageId', values);
  }

  Future<int> deleteAllByStageId(List<String> stageIdValues) {
    final values = stageIdValues.map((e) => [e]).toList();
    return deleteAllByIndex(r'stageId', values);
  }

  int deleteAllByStageIdSync(List<String> stageIdValues) {
    final values = stageIdValues.map((e) => [e]).toList();
    return deleteAllByIndexSync(r'stageId', values);
  }

  Future<Id> putByStageId(JourneyStageEntity object) {
    return putByIndex(r'stageId', object);
  }

  Id putByStageIdSync(JourneyStageEntity object, {bool saveLinks = true}) {
    return putByIndexSync(r'stageId', object, saveLinks: saveLinks);
  }

  Future<List<Id>> putAllByStageId(List<JourneyStageEntity> objects) {
    return putAllByIndex(r'stageId', objects);
  }

  List<Id> putAllByStageIdSync(List<JourneyStageEntity> objects,
      {bool saveLinks = true}) {
    return putAllByIndexSync(r'stageId', objects, saveLinks: saveLinks);
  }

  Future<JourneyStageEntity?> getByOrdinal(int ordinal) {
    return getByIndex(r'ordinal', [ordinal]);
  }

  JourneyStageEntity? getByOrdinalSync(int ordinal) {
    return getByIndexSync(r'ordinal', [ordinal]);
  }

  Future<bool> deleteByOrdinal(int ordinal) {
    return deleteByIndex(r'ordinal', [ordinal]);
  }

  bool deleteByOrdinalSync(int ordinal) {
    return deleteByIndexSync(r'ordinal', [ordinal]);
  }

  Future<List<JourneyStageEntity?>> getAllByOrdinal(List<int> ordinalValues) {
    final values = ordinalValues.map((e) => [e]).toList();
    return getAllByIndex(r'ordinal', values);
  }

  List<JourneyStageEntity?> getAllByOrdinalSync(List<int> ordinalValues) {
    final values = ordinalValues.map((e) => [e]).toList();
    return getAllByIndexSync(r'ordinal', values);
  }

  Future<int> deleteAllByOrdinal(List<int> ordinalValues) {
    final values = ordinalValues.map((e) => [e]).toList();
    return deleteAllByIndex(r'ordinal', values);
  }

  int deleteAllByOrdinalSync(List<int> ordinalValues) {
    final values = ordinalValues.map((e) => [e]).toList();
    return deleteAllByIndexSync(r'ordinal', values);
  }

  Future<Id> putByOrdinal(JourneyStageEntity object) {
    return putByIndex(r'ordinal', object);
  }

  Id putByOrdinalSync(JourneyStageEntity object, {bool saveLinks = true}) {
    return putByIndexSync(r'ordinal', object, saveLinks: saveLinks);
  }

  Future<List<Id>> putAllByOrdinal(List<JourneyStageEntity> objects) {
    return putAllByIndex(r'ordinal', objects);
  }

  List<Id> putAllByOrdinalSync(List<JourneyStageEntity> objects,
      {bool saveLinks = true}) {
    return putAllByIndexSync(r'ordinal', objects, saveLinks: saveLinks);
  }
}

extension JourneyStageEntityQueryWhereSort
    on QueryBuilder<JourneyStageEntity, JourneyStageEntity, QWhere> {
  QueryBuilder<JourneyStageEntity, JourneyStageEntity, QAfterWhere> anyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }

  QueryBuilder<JourneyStageEntity, JourneyStageEntity, QAfterWhere>
      anyOrdinal() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        const IndexWhereClause.any(indexName: r'ordinal'),
      );
    });
  }
}

extension JourneyStageEntityQueryWhere
    on QueryBuilder<JourneyStageEntity, JourneyStageEntity, QWhereClause> {
  QueryBuilder<JourneyStageEntity, JourneyStageEntity, QAfterWhereClause>
      idEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: id,
        upper: id,
      ));
    });
  }

  QueryBuilder<JourneyStageEntity, JourneyStageEntity, QAfterWhereClause>
      idNotEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(
              IdWhereClause.lessThan(upper: id, includeUpper: false),
            )
            .addWhereClause(
              IdWhereClause.greaterThan(lower: id, includeLower: false),
            );
      } else {
        return query
            .addWhereClause(
              IdWhereClause.greaterThan(lower: id, includeLower: false),
            )
            .addWhereClause(
              IdWhereClause.lessThan(upper: id, includeUpper: false),
            );
      }
    });
  }

  QueryBuilder<JourneyStageEntity, JourneyStageEntity, QAfterWhereClause>
      idGreaterThan(Id id, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: id, includeLower: include),
      );
    });
  }

  QueryBuilder<JourneyStageEntity, JourneyStageEntity, QAfterWhereClause>
      idLessThan(Id id, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: id, includeUpper: include),
      );
    });
  }

  QueryBuilder<JourneyStageEntity, JourneyStageEntity, QAfterWhereClause>
      idBetween(
    Id lowerId,
    Id upperId, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: lowerId,
        includeLower: includeLower,
        upper: upperId,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<JourneyStageEntity, JourneyStageEntity, QAfterWhereClause>
      stageIdEqualTo(String stageId) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.equalTo(
        indexName: r'stageId',
        value: [stageId],
      ));
    });
  }

  QueryBuilder<JourneyStageEntity, JourneyStageEntity, QAfterWhereClause>
      stageIdNotEqualTo(String stageId) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'stageId',
              lower: [],
              upper: [stageId],
              includeUpper: false,
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'stageId',
              lower: [stageId],
              includeLower: false,
              upper: [],
            ));
      } else {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'stageId',
              lower: [stageId],
              includeLower: false,
              upper: [],
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'stageId',
              lower: [],
              upper: [stageId],
              includeUpper: false,
            ));
      }
    });
  }

  QueryBuilder<JourneyStageEntity, JourneyStageEntity, QAfterWhereClause>
      ordinalEqualTo(int ordinal) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.equalTo(
        indexName: r'ordinal',
        value: [ordinal],
      ));
    });
  }

  QueryBuilder<JourneyStageEntity, JourneyStageEntity, QAfterWhereClause>
      ordinalNotEqualTo(int ordinal) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'ordinal',
              lower: [],
              upper: [ordinal],
              includeUpper: false,
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'ordinal',
              lower: [ordinal],
              includeLower: false,
              upper: [],
            ));
      } else {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'ordinal',
              lower: [ordinal],
              includeLower: false,
              upper: [],
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'ordinal',
              lower: [],
              upper: [ordinal],
              includeUpper: false,
            ));
      }
    });
  }

  QueryBuilder<JourneyStageEntity, JourneyStageEntity, QAfterWhereClause>
      ordinalGreaterThan(
    int ordinal, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.between(
        indexName: r'ordinal',
        lower: [ordinal],
        includeLower: include,
        upper: [],
      ));
    });
  }

  QueryBuilder<JourneyStageEntity, JourneyStageEntity, QAfterWhereClause>
      ordinalLessThan(
    int ordinal, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.between(
        indexName: r'ordinal',
        lower: [],
        upper: [ordinal],
        includeUpper: include,
      ));
    });
  }

  QueryBuilder<JourneyStageEntity, JourneyStageEntity, QAfterWhereClause>
      ordinalBetween(
    int lowerOrdinal,
    int upperOrdinal, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.between(
        indexName: r'ordinal',
        lower: [lowerOrdinal],
        includeLower: includeLower,
        upper: [upperOrdinal],
        includeUpper: includeUpper,
      ));
    });
  }
}

extension JourneyStageEntityQueryFilter
    on QueryBuilder<JourneyStageEntity, JourneyStageEntity, QFilterCondition> {
  QueryBuilder<JourneyStageEntity, JourneyStageEntity, QAfterFilterCondition>
      idEqualTo(Id value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<JourneyStageEntity, JourneyStageEntity, QAfterFilterCondition>
      idGreaterThan(
    Id value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<JourneyStageEntity, JourneyStageEntity, QAfterFilterCondition>
      idLessThan(
    Id value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<JourneyStageEntity, JourneyStageEntity, QAfterFilterCondition>
      idBetween(
    Id lower,
    Id upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'id',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<JourneyStageEntity, JourneyStageEntity, QAfterFilterCondition>
      ordinalEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'ordinal',
        value: value,
      ));
    });
  }

  QueryBuilder<JourneyStageEntity, JourneyStageEntity, QAfterFilterCondition>
      ordinalGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'ordinal',
        value: value,
      ));
    });
  }

  QueryBuilder<JourneyStageEntity, JourneyStageEntity, QAfterFilterCondition>
      ordinalLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'ordinal',
        value: value,
      ));
    });
  }

  QueryBuilder<JourneyStageEntity, JourneyStageEntity, QAfterFilterCondition>
      ordinalBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'ordinal',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<JourneyStageEntity, JourneyStageEntity, QAfterFilterCondition>
      requiredProgressEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'requiredProgress',
        value: value,
      ));
    });
  }

  QueryBuilder<JourneyStageEntity, JourneyStageEntity, QAfterFilterCondition>
      requiredProgressGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'requiredProgress',
        value: value,
      ));
    });
  }

  QueryBuilder<JourneyStageEntity, JourneyStageEntity, QAfterFilterCondition>
      requiredProgressLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'requiredProgress',
        value: value,
      ));
    });
  }

  QueryBuilder<JourneyStageEntity, JourneyStageEntity, QAfterFilterCondition>
      requiredProgressBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'requiredProgress',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<JourneyStageEntity, JourneyStageEntity, QAfterFilterCondition>
      stageIdEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'stageId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JourneyStageEntity, JourneyStageEntity, QAfterFilterCondition>
      stageIdGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'stageId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JourneyStageEntity, JourneyStageEntity, QAfterFilterCondition>
      stageIdLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'stageId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JourneyStageEntity, JourneyStageEntity, QAfterFilterCondition>
      stageIdBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'stageId',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JourneyStageEntity, JourneyStageEntity, QAfterFilterCondition>
      stageIdStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'stageId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JourneyStageEntity, JourneyStageEntity, QAfterFilterCondition>
      stageIdEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'stageId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JourneyStageEntity, JourneyStageEntity, QAfterFilterCondition>
      stageIdContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'stageId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JourneyStageEntity, JourneyStageEntity, QAfterFilterCondition>
      stageIdMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'stageId',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JourneyStageEntity, JourneyStageEntity, QAfterFilterCondition>
      stageIdIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'stageId',
        value: '',
      ));
    });
  }

  QueryBuilder<JourneyStageEntity, JourneyStageEntity, QAfterFilterCondition>
      stageIdIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'stageId',
        value: '',
      ));
    });
  }
}

extension JourneyStageEntityQueryObject
    on QueryBuilder<JourneyStageEntity, JourneyStageEntity, QFilterCondition> {}

extension JourneyStageEntityQueryLinks
    on QueryBuilder<JourneyStageEntity, JourneyStageEntity, QFilterCondition> {}

extension JourneyStageEntityQuerySortBy
    on QueryBuilder<JourneyStageEntity, JourneyStageEntity, QSortBy> {
  QueryBuilder<JourneyStageEntity, JourneyStageEntity, QAfterSortBy>
      sortByOrdinal() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'ordinal', Sort.asc);
    });
  }

  QueryBuilder<JourneyStageEntity, JourneyStageEntity, QAfterSortBy>
      sortByOrdinalDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'ordinal', Sort.desc);
    });
  }

  QueryBuilder<JourneyStageEntity, JourneyStageEntity, QAfterSortBy>
      sortByRequiredProgress() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'requiredProgress', Sort.asc);
    });
  }

  QueryBuilder<JourneyStageEntity, JourneyStageEntity, QAfterSortBy>
      sortByRequiredProgressDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'requiredProgress', Sort.desc);
    });
  }

  QueryBuilder<JourneyStageEntity, JourneyStageEntity, QAfterSortBy>
      sortByStageId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'stageId', Sort.asc);
    });
  }

  QueryBuilder<JourneyStageEntity, JourneyStageEntity, QAfterSortBy>
      sortByStageIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'stageId', Sort.desc);
    });
  }
}

extension JourneyStageEntityQuerySortThenBy
    on QueryBuilder<JourneyStageEntity, JourneyStageEntity, QSortThenBy> {
  QueryBuilder<JourneyStageEntity, JourneyStageEntity, QAfterSortBy>
      thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<JourneyStageEntity, JourneyStageEntity, QAfterSortBy>
      thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<JourneyStageEntity, JourneyStageEntity, QAfterSortBy>
      thenByOrdinal() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'ordinal', Sort.asc);
    });
  }

  QueryBuilder<JourneyStageEntity, JourneyStageEntity, QAfterSortBy>
      thenByOrdinalDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'ordinal', Sort.desc);
    });
  }

  QueryBuilder<JourneyStageEntity, JourneyStageEntity, QAfterSortBy>
      thenByRequiredProgress() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'requiredProgress', Sort.asc);
    });
  }

  QueryBuilder<JourneyStageEntity, JourneyStageEntity, QAfterSortBy>
      thenByRequiredProgressDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'requiredProgress', Sort.desc);
    });
  }

  QueryBuilder<JourneyStageEntity, JourneyStageEntity, QAfterSortBy>
      thenByStageId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'stageId', Sort.asc);
    });
  }

  QueryBuilder<JourneyStageEntity, JourneyStageEntity, QAfterSortBy>
      thenByStageIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'stageId', Sort.desc);
    });
  }
}

extension JourneyStageEntityQueryWhereDistinct
    on QueryBuilder<JourneyStageEntity, JourneyStageEntity, QDistinct> {
  QueryBuilder<JourneyStageEntity, JourneyStageEntity, QDistinct>
      distinctByOrdinal() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'ordinal');
    });
  }

  QueryBuilder<JourneyStageEntity, JourneyStageEntity, QDistinct>
      distinctByRequiredProgress() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'requiredProgress');
    });
  }

  QueryBuilder<JourneyStageEntity, JourneyStageEntity, QDistinct>
      distinctByStageId({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'stageId', caseSensitive: caseSensitive);
    });
  }
}

extension JourneyStageEntityQueryProperty
    on QueryBuilder<JourneyStageEntity, JourneyStageEntity, QQueryProperty> {
  QueryBuilder<JourneyStageEntity, int, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<JourneyStageEntity, int, QQueryOperations> ordinalProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'ordinal');
    });
  }

  QueryBuilder<JourneyStageEntity, int, QQueryOperations>
      requiredProgressProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'requiredProgress');
    });
  }

  QueryBuilder<JourneyStageEntity, String, QQueryOperations> stageIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'stageId');
    });
  }
}

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

extension GetStepActivityEntityCollection on Isar {
  IsarCollection<StepActivityEntity> get stepActivityEntitys =>
      this.collection();
}

const StepActivityEntitySchema = CollectionSchema(
  name: r'StepActivityEntity',
  id: 5085420392726638044,
  properties: {
    r'cipherText': PropertySchema(
      id: 0,
      name: r'cipherText',
      type: IsarType.longList,
    ),
    r'createdAt': PropertySchema(
      id: 1,
      name: r'createdAt',
      type: IsarType.dateTime,
    ),
    r'externalId': PropertySchema(
      id: 2,
      name: r'externalId',
      type: IsarType.string,
    ),
    r'keyVersion': PropertySchema(
      id: 3,
      name: r'keyVersion',
      type: IsarType.long,
    ),
    r'localDate': PropertySchema(
      id: 4,
      name: r'localDate',
      type: IsarType.string,
    ),
    r'mac': PropertySchema(
      id: 5,
      name: r'mac',
      type: IsarType.longList,
    ),
    r'nonce': PropertySchema(
      id: 6,
      name: r'nonce',
      type: IsarType.longList,
    )
  },
  estimateSize: _stepActivityEntityEstimateSize,
  serialize: _stepActivityEntitySerialize,
  deserialize: _stepActivityEntityDeserialize,
  deserializeProp: _stepActivityEntityDeserializeProp,
  idName: r'id',
  indexes: {
    r'externalId': IndexSchema(
      id: 8629824136592255998,
      name: r'externalId',
      unique: true,
      replace: true,
      properties: [
        IndexPropertySchema(
          name: r'externalId',
          type: IndexType.hash,
          caseSensitive: true,
        )
      ],
    )
  },
  links: {},
  embeddedSchemas: {},
  getId: _stepActivityEntityGetId,
  getLinks: _stepActivityEntityGetLinks,
  attach: _stepActivityEntityAttach,
  version: '3.4.1',
);

int _stepActivityEntityEstimateSize(
  StepActivityEntity object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  bytesCount += 3 + object.cipherText.length * 8;
  bytesCount += 3 + object.externalId.length * 3;
  bytesCount += 3 + object.localDate.length * 3;
  bytesCount += 3 + object.mac.length * 8;
  bytesCount += 3 + object.nonce.length * 8;
  return bytesCount;
}

void _stepActivityEntitySerialize(
  StepActivityEntity object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeLongList(offsets[0], object.cipherText);
  writer.writeDateTime(offsets[1], object.createdAt);
  writer.writeString(offsets[2], object.externalId);
  writer.writeLong(offsets[3], object.keyVersion);
  writer.writeString(offsets[4], object.localDate);
  writer.writeLongList(offsets[5], object.mac);
  writer.writeLongList(offsets[6], object.nonce);
}

StepActivityEntity _stepActivityEntityDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = StepActivityEntity();
  object.cipherText = reader.readLongList(offsets[0]) ?? [];
  object.createdAt = reader.readDateTime(offsets[1]);
  object.externalId = reader.readString(offsets[2]);
  object.id = id;
  object.keyVersion = reader.readLong(offsets[3]);
  object.localDate = reader.readString(offsets[4]);
  object.mac = reader.readLongList(offsets[5]) ?? [];
  object.nonce = reader.readLongList(offsets[6]) ?? [];
  return object;
}

P _stepActivityEntityDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readLongList(offset) ?? []) as P;
    case 1:
      return (reader.readDateTime(offset)) as P;
    case 2:
      return (reader.readString(offset)) as P;
    case 3:
      return (reader.readLong(offset)) as P;
    case 4:
      return (reader.readString(offset)) as P;
    case 5:
      return (reader.readLongList(offset) ?? []) as P;
    case 6:
      return (reader.readLongList(offset) ?? []) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

Id _stepActivityEntityGetId(StepActivityEntity object) {
  return object.id;
}

List<IsarLinkBase<dynamic>> _stepActivityEntityGetLinks(
    StepActivityEntity object) {
  return [];
}

void _stepActivityEntityAttach(
    IsarCollection<dynamic> col, Id id, StepActivityEntity object) {
  object.id = id;
}

extension StepActivityEntityByIndex on IsarCollection<StepActivityEntity> {
  Future<StepActivityEntity?> getByExternalId(String externalId) {
    return getByIndex(r'externalId', [externalId]);
  }

  StepActivityEntity? getByExternalIdSync(String externalId) {
    return getByIndexSync(r'externalId', [externalId]);
  }

  Future<bool> deleteByExternalId(String externalId) {
    return deleteByIndex(r'externalId', [externalId]);
  }

  bool deleteByExternalIdSync(String externalId) {
    return deleteByIndexSync(r'externalId', [externalId]);
  }

  Future<List<StepActivityEntity?>> getAllByExternalId(
      List<String> externalIdValues) {
    final values = externalIdValues.map((e) => [e]).toList();
    return getAllByIndex(r'externalId', values);
  }

  List<StepActivityEntity?> getAllByExternalIdSync(
      List<String> externalIdValues) {
    final values = externalIdValues.map((e) => [e]).toList();
    return getAllByIndexSync(r'externalId', values);
  }

  Future<int> deleteAllByExternalId(List<String> externalIdValues) {
    final values = externalIdValues.map((e) => [e]).toList();
    return deleteAllByIndex(r'externalId', values);
  }

  int deleteAllByExternalIdSync(List<String> externalIdValues) {
    final values = externalIdValues.map((e) => [e]).toList();
    return deleteAllByIndexSync(r'externalId', values);
  }

  Future<Id> putByExternalId(StepActivityEntity object) {
    return putByIndex(r'externalId', object);
  }

  Id putByExternalIdSync(StepActivityEntity object, {bool saveLinks = true}) {
    return putByIndexSync(r'externalId', object, saveLinks: saveLinks);
  }

  Future<List<Id>> putAllByExternalId(List<StepActivityEntity> objects) {
    return putAllByIndex(r'externalId', objects);
  }

  List<Id> putAllByExternalIdSync(List<StepActivityEntity> objects,
      {bool saveLinks = true}) {
    return putAllByIndexSync(r'externalId', objects, saveLinks: saveLinks);
  }
}

extension StepActivityEntityQueryWhereSort
    on QueryBuilder<StepActivityEntity, StepActivityEntity, QWhere> {
  QueryBuilder<StepActivityEntity, StepActivityEntity, QAfterWhere> anyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }
}

extension StepActivityEntityQueryWhere
    on QueryBuilder<StepActivityEntity, StepActivityEntity, QWhereClause> {
  QueryBuilder<StepActivityEntity, StepActivityEntity, QAfterWhereClause>
      idEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: id,
        upper: id,
      ));
    });
  }

  QueryBuilder<StepActivityEntity, StepActivityEntity, QAfterWhereClause>
      idNotEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(
              IdWhereClause.lessThan(upper: id, includeUpper: false),
            )
            .addWhereClause(
              IdWhereClause.greaterThan(lower: id, includeLower: false),
            );
      } else {
        return query
            .addWhereClause(
              IdWhereClause.greaterThan(lower: id, includeLower: false),
            )
            .addWhereClause(
              IdWhereClause.lessThan(upper: id, includeUpper: false),
            );
      }
    });
  }

  QueryBuilder<StepActivityEntity, StepActivityEntity, QAfterWhereClause>
      idGreaterThan(Id id, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: id, includeLower: include),
      );
    });
  }

  QueryBuilder<StepActivityEntity, StepActivityEntity, QAfterWhereClause>
      idLessThan(Id id, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: id, includeUpper: include),
      );
    });
  }

  QueryBuilder<StepActivityEntity, StepActivityEntity, QAfterWhereClause>
      idBetween(
    Id lowerId,
    Id upperId, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: lowerId,
        includeLower: includeLower,
        upper: upperId,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<StepActivityEntity, StepActivityEntity, QAfterWhereClause>
      externalIdEqualTo(String externalId) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.equalTo(
        indexName: r'externalId',
        value: [externalId],
      ));
    });
  }

  QueryBuilder<StepActivityEntity, StepActivityEntity, QAfterWhereClause>
      externalIdNotEqualTo(String externalId) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'externalId',
              lower: [],
              upper: [externalId],
              includeUpper: false,
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'externalId',
              lower: [externalId],
              includeLower: false,
              upper: [],
            ));
      } else {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'externalId',
              lower: [externalId],
              includeLower: false,
              upper: [],
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'externalId',
              lower: [],
              upper: [externalId],
              includeUpper: false,
            ));
      }
    });
  }
}

extension StepActivityEntityQueryFilter
    on QueryBuilder<StepActivityEntity, StepActivityEntity, QFilterCondition> {
  QueryBuilder<StepActivityEntity, StepActivityEntity, QAfterFilterCondition>
      cipherTextElementEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'cipherText',
        value: value,
      ));
    });
  }

  QueryBuilder<StepActivityEntity, StepActivityEntity, QAfterFilterCondition>
      cipherTextElementGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'cipherText',
        value: value,
      ));
    });
  }

  QueryBuilder<StepActivityEntity, StepActivityEntity, QAfterFilterCondition>
      cipherTextElementLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'cipherText',
        value: value,
      ));
    });
  }

  QueryBuilder<StepActivityEntity, StepActivityEntity, QAfterFilterCondition>
      cipherTextElementBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'cipherText',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<StepActivityEntity, StepActivityEntity, QAfterFilterCondition>
      cipherTextLengthEqualTo(int length) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'cipherText',
        length,
        true,
        length,
        true,
      );
    });
  }

  QueryBuilder<StepActivityEntity, StepActivityEntity, QAfterFilterCondition>
      cipherTextIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'cipherText',
        0,
        true,
        0,
        true,
      );
    });
  }

  QueryBuilder<StepActivityEntity, StepActivityEntity, QAfterFilterCondition>
      cipherTextIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'cipherText',
        0,
        false,
        999999,
        true,
      );
    });
  }

  QueryBuilder<StepActivityEntity, StepActivityEntity, QAfterFilterCondition>
      cipherTextLengthLessThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'cipherText',
        0,
        true,
        length,
        include,
      );
    });
  }

  QueryBuilder<StepActivityEntity, StepActivityEntity, QAfterFilterCondition>
      cipherTextLengthGreaterThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'cipherText',
        length,
        include,
        999999,
        true,
      );
    });
  }

  QueryBuilder<StepActivityEntity, StepActivityEntity, QAfterFilterCondition>
      cipherTextLengthBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'cipherText',
        lower,
        includeLower,
        upper,
        includeUpper,
      );
    });
  }

  QueryBuilder<StepActivityEntity, StepActivityEntity, QAfterFilterCondition>
      createdAtEqualTo(DateTime value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'createdAt',
        value: value,
      ));
    });
  }

  QueryBuilder<StepActivityEntity, StepActivityEntity, QAfterFilterCondition>
      createdAtGreaterThan(
    DateTime value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'createdAt',
        value: value,
      ));
    });
  }

  QueryBuilder<StepActivityEntity, StepActivityEntity, QAfterFilterCondition>
      createdAtLessThan(
    DateTime value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'createdAt',
        value: value,
      ));
    });
  }

  QueryBuilder<StepActivityEntity, StepActivityEntity, QAfterFilterCondition>
      createdAtBetween(
    DateTime lower,
    DateTime upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'createdAt',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<StepActivityEntity, StepActivityEntity, QAfterFilterCondition>
      externalIdEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'externalId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<StepActivityEntity, StepActivityEntity, QAfterFilterCondition>
      externalIdGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'externalId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<StepActivityEntity, StepActivityEntity, QAfterFilterCondition>
      externalIdLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'externalId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<StepActivityEntity, StepActivityEntity, QAfterFilterCondition>
      externalIdBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'externalId',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<StepActivityEntity, StepActivityEntity, QAfterFilterCondition>
      externalIdStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'externalId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<StepActivityEntity, StepActivityEntity, QAfterFilterCondition>
      externalIdEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'externalId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<StepActivityEntity, StepActivityEntity, QAfterFilterCondition>
      externalIdContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'externalId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<StepActivityEntity, StepActivityEntity, QAfterFilterCondition>
      externalIdMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'externalId',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<StepActivityEntity, StepActivityEntity, QAfterFilterCondition>
      externalIdIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'externalId',
        value: '',
      ));
    });
  }

  QueryBuilder<StepActivityEntity, StepActivityEntity, QAfterFilterCondition>
      externalIdIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'externalId',
        value: '',
      ));
    });
  }

  QueryBuilder<StepActivityEntity, StepActivityEntity, QAfterFilterCondition>
      idEqualTo(Id value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<StepActivityEntity, StepActivityEntity, QAfterFilterCondition>
      idGreaterThan(
    Id value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<StepActivityEntity, StepActivityEntity, QAfterFilterCondition>
      idLessThan(
    Id value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<StepActivityEntity, StepActivityEntity, QAfterFilterCondition>
      idBetween(
    Id lower,
    Id upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'id',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<StepActivityEntity, StepActivityEntity, QAfterFilterCondition>
      keyVersionEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'keyVersion',
        value: value,
      ));
    });
  }

  QueryBuilder<StepActivityEntity, StepActivityEntity, QAfterFilterCondition>
      keyVersionGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'keyVersion',
        value: value,
      ));
    });
  }

  QueryBuilder<StepActivityEntity, StepActivityEntity, QAfterFilterCondition>
      keyVersionLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'keyVersion',
        value: value,
      ));
    });
  }

  QueryBuilder<StepActivityEntity, StepActivityEntity, QAfterFilterCondition>
      keyVersionBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'keyVersion',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<StepActivityEntity, StepActivityEntity, QAfterFilterCondition>
      localDateEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'localDate',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<StepActivityEntity, StepActivityEntity, QAfterFilterCondition>
      localDateGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'localDate',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<StepActivityEntity, StepActivityEntity, QAfterFilterCondition>
      localDateLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'localDate',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<StepActivityEntity, StepActivityEntity, QAfterFilterCondition>
      localDateBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'localDate',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<StepActivityEntity, StepActivityEntity, QAfterFilterCondition>
      localDateStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'localDate',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<StepActivityEntity, StepActivityEntity, QAfterFilterCondition>
      localDateEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'localDate',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<StepActivityEntity, StepActivityEntity, QAfterFilterCondition>
      localDateContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'localDate',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<StepActivityEntity, StepActivityEntity, QAfterFilterCondition>
      localDateMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'localDate',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<StepActivityEntity, StepActivityEntity, QAfterFilterCondition>
      localDateIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'localDate',
        value: '',
      ));
    });
  }

  QueryBuilder<StepActivityEntity, StepActivityEntity, QAfterFilterCondition>
      localDateIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'localDate',
        value: '',
      ));
    });
  }

  QueryBuilder<StepActivityEntity, StepActivityEntity, QAfterFilterCondition>
      macElementEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'mac',
        value: value,
      ));
    });
  }

  QueryBuilder<StepActivityEntity, StepActivityEntity, QAfterFilterCondition>
      macElementGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'mac',
        value: value,
      ));
    });
  }

  QueryBuilder<StepActivityEntity, StepActivityEntity, QAfterFilterCondition>
      macElementLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'mac',
        value: value,
      ));
    });
  }

  QueryBuilder<StepActivityEntity, StepActivityEntity, QAfterFilterCondition>
      macElementBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'mac',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<StepActivityEntity, StepActivityEntity, QAfterFilterCondition>
      macLengthEqualTo(int length) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'mac',
        length,
        true,
        length,
        true,
      );
    });
  }

  QueryBuilder<StepActivityEntity, StepActivityEntity, QAfterFilterCondition>
      macIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'mac',
        0,
        true,
        0,
        true,
      );
    });
  }

  QueryBuilder<StepActivityEntity, StepActivityEntity, QAfterFilterCondition>
      macIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'mac',
        0,
        false,
        999999,
        true,
      );
    });
  }

  QueryBuilder<StepActivityEntity, StepActivityEntity, QAfterFilterCondition>
      macLengthLessThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'mac',
        0,
        true,
        length,
        include,
      );
    });
  }

  QueryBuilder<StepActivityEntity, StepActivityEntity, QAfterFilterCondition>
      macLengthGreaterThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'mac',
        length,
        include,
        999999,
        true,
      );
    });
  }

  QueryBuilder<StepActivityEntity, StepActivityEntity, QAfterFilterCondition>
      macLengthBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'mac',
        lower,
        includeLower,
        upper,
        includeUpper,
      );
    });
  }

  QueryBuilder<StepActivityEntity, StepActivityEntity, QAfterFilterCondition>
      nonceElementEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'nonce',
        value: value,
      ));
    });
  }

  QueryBuilder<StepActivityEntity, StepActivityEntity, QAfterFilterCondition>
      nonceElementGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'nonce',
        value: value,
      ));
    });
  }

  QueryBuilder<StepActivityEntity, StepActivityEntity, QAfterFilterCondition>
      nonceElementLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'nonce',
        value: value,
      ));
    });
  }

  QueryBuilder<StepActivityEntity, StepActivityEntity, QAfterFilterCondition>
      nonceElementBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'nonce',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<StepActivityEntity, StepActivityEntity, QAfterFilterCondition>
      nonceLengthEqualTo(int length) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'nonce',
        length,
        true,
        length,
        true,
      );
    });
  }

  QueryBuilder<StepActivityEntity, StepActivityEntity, QAfterFilterCondition>
      nonceIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'nonce',
        0,
        true,
        0,
        true,
      );
    });
  }

  QueryBuilder<StepActivityEntity, StepActivityEntity, QAfterFilterCondition>
      nonceIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'nonce',
        0,
        false,
        999999,
        true,
      );
    });
  }

  QueryBuilder<StepActivityEntity, StepActivityEntity, QAfterFilterCondition>
      nonceLengthLessThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'nonce',
        0,
        true,
        length,
        include,
      );
    });
  }

  QueryBuilder<StepActivityEntity, StepActivityEntity, QAfterFilterCondition>
      nonceLengthGreaterThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'nonce',
        length,
        include,
        999999,
        true,
      );
    });
  }

  QueryBuilder<StepActivityEntity, StepActivityEntity, QAfterFilterCondition>
      nonceLengthBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'nonce',
        lower,
        includeLower,
        upper,
        includeUpper,
      );
    });
  }
}

extension StepActivityEntityQueryObject
    on QueryBuilder<StepActivityEntity, StepActivityEntity, QFilterCondition> {}

extension StepActivityEntityQueryLinks
    on QueryBuilder<StepActivityEntity, StepActivityEntity, QFilterCondition> {}

extension StepActivityEntityQuerySortBy
    on QueryBuilder<StepActivityEntity, StepActivityEntity, QSortBy> {
  QueryBuilder<StepActivityEntity, StepActivityEntity, QAfterSortBy>
      sortByCreatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdAt', Sort.asc);
    });
  }

  QueryBuilder<StepActivityEntity, StepActivityEntity, QAfterSortBy>
      sortByCreatedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdAt', Sort.desc);
    });
  }

  QueryBuilder<StepActivityEntity, StepActivityEntity, QAfterSortBy>
      sortByExternalId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'externalId', Sort.asc);
    });
  }

  QueryBuilder<StepActivityEntity, StepActivityEntity, QAfterSortBy>
      sortByExternalIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'externalId', Sort.desc);
    });
  }

  QueryBuilder<StepActivityEntity, StepActivityEntity, QAfterSortBy>
      sortByKeyVersion() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'keyVersion', Sort.asc);
    });
  }

  QueryBuilder<StepActivityEntity, StepActivityEntity, QAfterSortBy>
      sortByKeyVersionDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'keyVersion', Sort.desc);
    });
  }

  QueryBuilder<StepActivityEntity, StepActivityEntity, QAfterSortBy>
      sortByLocalDate() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'localDate', Sort.asc);
    });
  }

  QueryBuilder<StepActivityEntity, StepActivityEntity, QAfterSortBy>
      sortByLocalDateDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'localDate', Sort.desc);
    });
  }
}

extension StepActivityEntityQuerySortThenBy
    on QueryBuilder<StepActivityEntity, StepActivityEntity, QSortThenBy> {
  QueryBuilder<StepActivityEntity, StepActivityEntity, QAfterSortBy>
      thenByCreatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdAt', Sort.asc);
    });
  }

  QueryBuilder<StepActivityEntity, StepActivityEntity, QAfterSortBy>
      thenByCreatedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdAt', Sort.desc);
    });
  }

  QueryBuilder<StepActivityEntity, StepActivityEntity, QAfterSortBy>
      thenByExternalId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'externalId', Sort.asc);
    });
  }

  QueryBuilder<StepActivityEntity, StepActivityEntity, QAfterSortBy>
      thenByExternalIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'externalId', Sort.desc);
    });
  }

  QueryBuilder<StepActivityEntity, StepActivityEntity, QAfterSortBy>
      thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<StepActivityEntity, StepActivityEntity, QAfterSortBy>
      thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<StepActivityEntity, StepActivityEntity, QAfterSortBy>
      thenByKeyVersion() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'keyVersion', Sort.asc);
    });
  }

  QueryBuilder<StepActivityEntity, StepActivityEntity, QAfterSortBy>
      thenByKeyVersionDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'keyVersion', Sort.desc);
    });
  }

  QueryBuilder<StepActivityEntity, StepActivityEntity, QAfterSortBy>
      thenByLocalDate() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'localDate', Sort.asc);
    });
  }

  QueryBuilder<StepActivityEntity, StepActivityEntity, QAfterSortBy>
      thenByLocalDateDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'localDate', Sort.desc);
    });
  }
}

extension StepActivityEntityQueryWhereDistinct
    on QueryBuilder<StepActivityEntity, StepActivityEntity, QDistinct> {
  QueryBuilder<StepActivityEntity, StepActivityEntity, QDistinct>
      distinctByCipherText() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'cipherText');
    });
  }

  QueryBuilder<StepActivityEntity, StepActivityEntity, QDistinct>
      distinctByCreatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'createdAt');
    });
  }

  QueryBuilder<StepActivityEntity, StepActivityEntity, QDistinct>
      distinctByExternalId({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'externalId', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<StepActivityEntity, StepActivityEntity, QDistinct>
      distinctByKeyVersion() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'keyVersion');
    });
  }

  QueryBuilder<StepActivityEntity, StepActivityEntity, QDistinct>
      distinctByLocalDate({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'localDate', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<StepActivityEntity, StepActivityEntity, QDistinct>
      distinctByMac() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'mac');
    });
  }

  QueryBuilder<StepActivityEntity, StepActivityEntity, QDistinct>
      distinctByNonce() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'nonce');
    });
  }
}

extension StepActivityEntityQueryProperty
    on QueryBuilder<StepActivityEntity, StepActivityEntity, QQueryProperty> {
  QueryBuilder<StepActivityEntity, int, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<StepActivityEntity, List<int>, QQueryOperations>
      cipherTextProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'cipherText');
    });
  }

  QueryBuilder<StepActivityEntity, DateTime, QQueryOperations>
      createdAtProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'createdAt');
    });
  }

  QueryBuilder<StepActivityEntity, String, QQueryOperations>
      externalIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'externalId');
    });
  }

  QueryBuilder<StepActivityEntity, int, QQueryOperations> keyVersionProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'keyVersion');
    });
  }

  QueryBuilder<StepActivityEntity, String, QQueryOperations>
      localDateProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'localDate');
    });
  }

  QueryBuilder<StepActivityEntity, List<int>, QQueryOperations> macProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'mac');
    });
  }

  QueryBuilder<StepActivityEntity, List<int>, QQueryOperations>
      nonceProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'nonce');
    });
  }
}

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

extension GetExerciseActivityEntityCollection on Isar {
  IsarCollection<ExerciseActivityEntity> get exerciseActivityEntitys =>
      this.collection();
}

const ExerciseActivityEntitySchema = CollectionSchema(
  name: r'ExerciseActivityEntity',
  id: -6017822650000720237,
  properties: {
    r'cipherText': PropertySchema(
      id: 0,
      name: r'cipherText',
      type: IsarType.longList,
    ),
    r'createdAt': PropertySchema(
      id: 1,
      name: r'createdAt',
      type: IsarType.dateTime,
    ),
    r'externalId': PropertySchema(
      id: 2,
      name: r'externalId',
      type: IsarType.string,
    ),
    r'keyVersion': PropertySchema(
      id: 3,
      name: r'keyVersion',
      type: IsarType.long,
    ),
    r'localDate': PropertySchema(
      id: 4,
      name: r'localDate',
      type: IsarType.string,
    ),
    r'mac': PropertySchema(
      id: 5,
      name: r'mac',
      type: IsarType.longList,
    ),
    r'nonce': PropertySchema(
      id: 6,
      name: r'nonce',
      type: IsarType.longList,
    )
  },
  estimateSize: _exerciseActivityEntityEstimateSize,
  serialize: _exerciseActivityEntitySerialize,
  deserialize: _exerciseActivityEntityDeserialize,
  deserializeProp: _exerciseActivityEntityDeserializeProp,
  idName: r'id',
  indexes: {
    r'externalId': IndexSchema(
      id: 8629824136592255998,
      name: r'externalId',
      unique: true,
      replace: true,
      properties: [
        IndexPropertySchema(
          name: r'externalId',
          type: IndexType.hash,
          caseSensitive: true,
        )
      ],
    )
  },
  links: {},
  embeddedSchemas: {},
  getId: _exerciseActivityEntityGetId,
  getLinks: _exerciseActivityEntityGetLinks,
  attach: _exerciseActivityEntityAttach,
  version: '3.4.1',
);

int _exerciseActivityEntityEstimateSize(
  ExerciseActivityEntity object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  bytesCount += 3 + object.cipherText.length * 8;
  bytesCount += 3 + object.externalId.length * 3;
  bytesCount += 3 + object.localDate.length * 3;
  bytesCount += 3 + object.mac.length * 8;
  bytesCount += 3 + object.nonce.length * 8;
  return bytesCount;
}

void _exerciseActivityEntitySerialize(
  ExerciseActivityEntity object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeLongList(offsets[0], object.cipherText);
  writer.writeDateTime(offsets[1], object.createdAt);
  writer.writeString(offsets[2], object.externalId);
  writer.writeLong(offsets[3], object.keyVersion);
  writer.writeString(offsets[4], object.localDate);
  writer.writeLongList(offsets[5], object.mac);
  writer.writeLongList(offsets[6], object.nonce);
}

ExerciseActivityEntity _exerciseActivityEntityDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = ExerciseActivityEntity();
  object.cipherText = reader.readLongList(offsets[0]) ?? [];
  object.createdAt = reader.readDateTime(offsets[1]);
  object.externalId = reader.readString(offsets[2]);
  object.id = id;
  object.keyVersion = reader.readLong(offsets[3]);
  object.localDate = reader.readString(offsets[4]);
  object.mac = reader.readLongList(offsets[5]) ?? [];
  object.nonce = reader.readLongList(offsets[6]) ?? [];
  return object;
}

P _exerciseActivityEntityDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readLongList(offset) ?? []) as P;
    case 1:
      return (reader.readDateTime(offset)) as P;
    case 2:
      return (reader.readString(offset)) as P;
    case 3:
      return (reader.readLong(offset)) as P;
    case 4:
      return (reader.readString(offset)) as P;
    case 5:
      return (reader.readLongList(offset) ?? []) as P;
    case 6:
      return (reader.readLongList(offset) ?? []) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

Id _exerciseActivityEntityGetId(ExerciseActivityEntity object) {
  return object.id;
}

List<IsarLinkBase<dynamic>> _exerciseActivityEntityGetLinks(
    ExerciseActivityEntity object) {
  return [];
}

void _exerciseActivityEntityAttach(
    IsarCollection<dynamic> col, Id id, ExerciseActivityEntity object) {
  object.id = id;
}

extension ExerciseActivityEntityByIndex
    on IsarCollection<ExerciseActivityEntity> {
  Future<ExerciseActivityEntity?> getByExternalId(String externalId) {
    return getByIndex(r'externalId', [externalId]);
  }

  ExerciseActivityEntity? getByExternalIdSync(String externalId) {
    return getByIndexSync(r'externalId', [externalId]);
  }

  Future<bool> deleteByExternalId(String externalId) {
    return deleteByIndex(r'externalId', [externalId]);
  }

  bool deleteByExternalIdSync(String externalId) {
    return deleteByIndexSync(r'externalId', [externalId]);
  }

  Future<List<ExerciseActivityEntity?>> getAllByExternalId(
      List<String> externalIdValues) {
    final values = externalIdValues.map((e) => [e]).toList();
    return getAllByIndex(r'externalId', values);
  }

  List<ExerciseActivityEntity?> getAllByExternalIdSync(
      List<String> externalIdValues) {
    final values = externalIdValues.map((e) => [e]).toList();
    return getAllByIndexSync(r'externalId', values);
  }

  Future<int> deleteAllByExternalId(List<String> externalIdValues) {
    final values = externalIdValues.map((e) => [e]).toList();
    return deleteAllByIndex(r'externalId', values);
  }

  int deleteAllByExternalIdSync(List<String> externalIdValues) {
    final values = externalIdValues.map((e) => [e]).toList();
    return deleteAllByIndexSync(r'externalId', values);
  }

  Future<Id> putByExternalId(ExerciseActivityEntity object) {
    return putByIndex(r'externalId', object);
  }

  Id putByExternalIdSync(ExerciseActivityEntity object,
      {bool saveLinks = true}) {
    return putByIndexSync(r'externalId', object, saveLinks: saveLinks);
  }

  Future<List<Id>> putAllByExternalId(List<ExerciseActivityEntity> objects) {
    return putAllByIndex(r'externalId', objects);
  }

  List<Id> putAllByExternalIdSync(List<ExerciseActivityEntity> objects,
      {bool saveLinks = true}) {
    return putAllByIndexSync(r'externalId', objects, saveLinks: saveLinks);
  }
}

extension ExerciseActivityEntityQueryWhereSort
    on QueryBuilder<ExerciseActivityEntity, ExerciseActivityEntity, QWhere> {
  QueryBuilder<ExerciseActivityEntity, ExerciseActivityEntity, QAfterWhere>
      anyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }
}

extension ExerciseActivityEntityQueryWhere on QueryBuilder<
    ExerciseActivityEntity, ExerciseActivityEntity, QWhereClause> {
  QueryBuilder<ExerciseActivityEntity, ExerciseActivityEntity,
      QAfterWhereClause> idEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: id,
        upper: id,
      ));
    });
  }

  QueryBuilder<ExerciseActivityEntity, ExerciseActivityEntity,
      QAfterWhereClause> idNotEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(
              IdWhereClause.lessThan(upper: id, includeUpper: false),
            )
            .addWhereClause(
              IdWhereClause.greaterThan(lower: id, includeLower: false),
            );
      } else {
        return query
            .addWhereClause(
              IdWhereClause.greaterThan(lower: id, includeLower: false),
            )
            .addWhereClause(
              IdWhereClause.lessThan(upper: id, includeUpper: false),
            );
      }
    });
  }

  QueryBuilder<ExerciseActivityEntity, ExerciseActivityEntity,
      QAfterWhereClause> idGreaterThan(Id id, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: id, includeLower: include),
      );
    });
  }

  QueryBuilder<ExerciseActivityEntity, ExerciseActivityEntity,
      QAfterWhereClause> idLessThan(Id id, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: id, includeUpper: include),
      );
    });
  }

  QueryBuilder<ExerciseActivityEntity, ExerciseActivityEntity,
      QAfterWhereClause> idBetween(
    Id lowerId,
    Id upperId, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: lowerId,
        includeLower: includeLower,
        upper: upperId,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<ExerciseActivityEntity, ExerciseActivityEntity,
      QAfterWhereClause> externalIdEqualTo(String externalId) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.equalTo(
        indexName: r'externalId',
        value: [externalId],
      ));
    });
  }

  QueryBuilder<ExerciseActivityEntity, ExerciseActivityEntity,
      QAfterWhereClause> externalIdNotEqualTo(String externalId) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'externalId',
              lower: [],
              upper: [externalId],
              includeUpper: false,
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'externalId',
              lower: [externalId],
              includeLower: false,
              upper: [],
            ));
      } else {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'externalId',
              lower: [externalId],
              includeLower: false,
              upper: [],
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'externalId',
              lower: [],
              upper: [externalId],
              includeUpper: false,
            ));
      }
    });
  }
}

extension ExerciseActivityEntityQueryFilter on QueryBuilder<
    ExerciseActivityEntity, ExerciseActivityEntity, QFilterCondition> {
  QueryBuilder<ExerciseActivityEntity, ExerciseActivityEntity,
      QAfterFilterCondition> cipherTextElementEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'cipherText',
        value: value,
      ));
    });
  }

  QueryBuilder<ExerciseActivityEntity, ExerciseActivityEntity,
      QAfterFilterCondition> cipherTextElementGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'cipherText',
        value: value,
      ));
    });
  }

  QueryBuilder<ExerciseActivityEntity, ExerciseActivityEntity,
      QAfterFilterCondition> cipherTextElementLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'cipherText',
        value: value,
      ));
    });
  }

  QueryBuilder<ExerciseActivityEntity, ExerciseActivityEntity,
      QAfterFilterCondition> cipherTextElementBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'cipherText',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<ExerciseActivityEntity, ExerciseActivityEntity,
      QAfterFilterCondition> cipherTextLengthEqualTo(int length) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'cipherText',
        length,
        true,
        length,
        true,
      );
    });
  }

  QueryBuilder<ExerciseActivityEntity, ExerciseActivityEntity,
      QAfterFilterCondition> cipherTextIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'cipherText',
        0,
        true,
        0,
        true,
      );
    });
  }

  QueryBuilder<ExerciseActivityEntity, ExerciseActivityEntity,
      QAfterFilterCondition> cipherTextIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'cipherText',
        0,
        false,
        999999,
        true,
      );
    });
  }

  QueryBuilder<ExerciseActivityEntity, ExerciseActivityEntity,
      QAfterFilterCondition> cipherTextLengthLessThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'cipherText',
        0,
        true,
        length,
        include,
      );
    });
  }

  QueryBuilder<ExerciseActivityEntity, ExerciseActivityEntity,
      QAfterFilterCondition> cipherTextLengthGreaterThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'cipherText',
        length,
        include,
        999999,
        true,
      );
    });
  }

  QueryBuilder<ExerciseActivityEntity, ExerciseActivityEntity,
      QAfterFilterCondition> cipherTextLengthBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'cipherText',
        lower,
        includeLower,
        upper,
        includeUpper,
      );
    });
  }

  QueryBuilder<ExerciseActivityEntity, ExerciseActivityEntity,
      QAfterFilterCondition> createdAtEqualTo(DateTime value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'createdAt',
        value: value,
      ));
    });
  }

  QueryBuilder<ExerciseActivityEntity, ExerciseActivityEntity,
      QAfterFilterCondition> createdAtGreaterThan(
    DateTime value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'createdAt',
        value: value,
      ));
    });
  }

  QueryBuilder<ExerciseActivityEntity, ExerciseActivityEntity,
      QAfterFilterCondition> createdAtLessThan(
    DateTime value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'createdAt',
        value: value,
      ));
    });
  }

  QueryBuilder<ExerciseActivityEntity, ExerciseActivityEntity,
      QAfterFilterCondition> createdAtBetween(
    DateTime lower,
    DateTime upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'createdAt',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<ExerciseActivityEntity, ExerciseActivityEntity,
      QAfterFilterCondition> externalIdEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'externalId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ExerciseActivityEntity, ExerciseActivityEntity,
      QAfterFilterCondition> externalIdGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'externalId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ExerciseActivityEntity, ExerciseActivityEntity,
      QAfterFilterCondition> externalIdLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'externalId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ExerciseActivityEntity, ExerciseActivityEntity,
      QAfterFilterCondition> externalIdBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'externalId',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ExerciseActivityEntity, ExerciseActivityEntity,
      QAfterFilterCondition> externalIdStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'externalId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ExerciseActivityEntity, ExerciseActivityEntity,
      QAfterFilterCondition> externalIdEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'externalId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ExerciseActivityEntity, ExerciseActivityEntity,
          QAfterFilterCondition>
      externalIdContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'externalId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ExerciseActivityEntity, ExerciseActivityEntity,
          QAfterFilterCondition>
      externalIdMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'externalId',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ExerciseActivityEntity, ExerciseActivityEntity,
      QAfterFilterCondition> externalIdIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'externalId',
        value: '',
      ));
    });
  }

  QueryBuilder<ExerciseActivityEntity, ExerciseActivityEntity,
      QAfterFilterCondition> externalIdIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'externalId',
        value: '',
      ));
    });
  }

  QueryBuilder<ExerciseActivityEntity, ExerciseActivityEntity,
      QAfterFilterCondition> idEqualTo(Id value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<ExerciseActivityEntity, ExerciseActivityEntity,
      QAfterFilterCondition> idGreaterThan(
    Id value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<ExerciseActivityEntity, ExerciseActivityEntity,
      QAfterFilterCondition> idLessThan(
    Id value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<ExerciseActivityEntity, ExerciseActivityEntity,
      QAfterFilterCondition> idBetween(
    Id lower,
    Id upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'id',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<ExerciseActivityEntity, ExerciseActivityEntity,
      QAfterFilterCondition> keyVersionEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'keyVersion',
        value: value,
      ));
    });
  }

  QueryBuilder<ExerciseActivityEntity, ExerciseActivityEntity,
      QAfterFilterCondition> keyVersionGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'keyVersion',
        value: value,
      ));
    });
  }

  QueryBuilder<ExerciseActivityEntity, ExerciseActivityEntity,
      QAfterFilterCondition> keyVersionLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'keyVersion',
        value: value,
      ));
    });
  }

  QueryBuilder<ExerciseActivityEntity, ExerciseActivityEntity,
      QAfterFilterCondition> keyVersionBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'keyVersion',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<ExerciseActivityEntity, ExerciseActivityEntity,
      QAfterFilterCondition> localDateEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'localDate',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ExerciseActivityEntity, ExerciseActivityEntity,
      QAfterFilterCondition> localDateGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'localDate',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ExerciseActivityEntity, ExerciseActivityEntity,
      QAfterFilterCondition> localDateLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'localDate',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ExerciseActivityEntity, ExerciseActivityEntity,
      QAfterFilterCondition> localDateBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'localDate',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ExerciseActivityEntity, ExerciseActivityEntity,
      QAfterFilterCondition> localDateStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'localDate',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ExerciseActivityEntity, ExerciseActivityEntity,
      QAfterFilterCondition> localDateEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'localDate',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ExerciseActivityEntity, ExerciseActivityEntity,
          QAfterFilterCondition>
      localDateContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'localDate',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ExerciseActivityEntity, ExerciseActivityEntity,
          QAfterFilterCondition>
      localDateMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'localDate',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ExerciseActivityEntity, ExerciseActivityEntity,
      QAfterFilterCondition> localDateIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'localDate',
        value: '',
      ));
    });
  }

  QueryBuilder<ExerciseActivityEntity, ExerciseActivityEntity,
      QAfterFilterCondition> localDateIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'localDate',
        value: '',
      ));
    });
  }

  QueryBuilder<ExerciseActivityEntity, ExerciseActivityEntity,
      QAfterFilterCondition> macElementEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'mac',
        value: value,
      ));
    });
  }

  QueryBuilder<ExerciseActivityEntity, ExerciseActivityEntity,
      QAfterFilterCondition> macElementGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'mac',
        value: value,
      ));
    });
  }

  QueryBuilder<ExerciseActivityEntity, ExerciseActivityEntity,
      QAfterFilterCondition> macElementLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'mac',
        value: value,
      ));
    });
  }

  QueryBuilder<ExerciseActivityEntity, ExerciseActivityEntity,
      QAfterFilterCondition> macElementBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'mac',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<ExerciseActivityEntity, ExerciseActivityEntity,
      QAfterFilterCondition> macLengthEqualTo(int length) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'mac',
        length,
        true,
        length,
        true,
      );
    });
  }

  QueryBuilder<ExerciseActivityEntity, ExerciseActivityEntity,
      QAfterFilterCondition> macIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'mac',
        0,
        true,
        0,
        true,
      );
    });
  }

  QueryBuilder<ExerciseActivityEntity, ExerciseActivityEntity,
      QAfterFilterCondition> macIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'mac',
        0,
        false,
        999999,
        true,
      );
    });
  }

  QueryBuilder<ExerciseActivityEntity, ExerciseActivityEntity,
      QAfterFilterCondition> macLengthLessThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'mac',
        0,
        true,
        length,
        include,
      );
    });
  }

  QueryBuilder<ExerciseActivityEntity, ExerciseActivityEntity,
      QAfterFilterCondition> macLengthGreaterThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'mac',
        length,
        include,
        999999,
        true,
      );
    });
  }

  QueryBuilder<ExerciseActivityEntity, ExerciseActivityEntity,
      QAfterFilterCondition> macLengthBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'mac',
        lower,
        includeLower,
        upper,
        includeUpper,
      );
    });
  }

  QueryBuilder<ExerciseActivityEntity, ExerciseActivityEntity,
      QAfterFilterCondition> nonceElementEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'nonce',
        value: value,
      ));
    });
  }

  QueryBuilder<ExerciseActivityEntity, ExerciseActivityEntity,
      QAfterFilterCondition> nonceElementGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'nonce',
        value: value,
      ));
    });
  }

  QueryBuilder<ExerciseActivityEntity, ExerciseActivityEntity,
      QAfterFilterCondition> nonceElementLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'nonce',
        value: value,
      ));
    });
  }

  QueryBuilder<ExerciseActivityEntity, ExerciseActivityEntity,
      QAfterFilterCondition> nonceElementBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'nonce',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<ExerciseActivityEntity, ExerciseActivityEntity,
      QAfterFilterCondition> nonceLengthEqualTo(int length) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'nonce',
        length,
        true,
        length,
        true,
      );
    });
  }

  QueryBuilder<ExerciseActivityEntity, ExerciseActivityEntity,
      QAfterFilterCondition> nonceIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'nonce',
        0,
        true,
        0,
        true,
      );
    });
  }

  QueryBuilder<ExerciseActivityEntity, ExerciseActivityEntity,
      QAfterFilterCondition> nonceIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'nonce',
        0,
        false,
        999999,
        true,
      );
    });
  }

  QueryBuilder<ExerciseActivityEntity, ExerciseActivityEntity,
      QAfterFilterCondition> nonceLengthLessThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'nonce',
        0,
        true,
        length,
        include,
      );
    });
  }

  QueryBuilder<ExerciseActivityEntity, ExerciseActivityEntity,
      QAfterFilterCondition> nonceLengthGreaterThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'nonce',
        length,
        include,
        999999,
        true,
      );
    });
  }

  QueryBuilder<ExerciseActivityEntity, ExerciseActivityEntity,
      QAfterFilterCondition> nonceLengthBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'nonce',
        lower,
        includeLower,
        upper,
        includeUpper,
      );
    });
  }
}

extension ExerciseActivityEntityQueryObject on QueryBuilder<
    ExerciseActivityEntity, ExerciseActivityEntity, QFilterCondition> {}

extension ExerciseActivityEntityQueryLinks on QueryBuilder<
    ExerciseActivityEntity, ExerciseActivityEntity, QFilterCondition> {}

extension ExerciseActivityEntityQuerySortBy
    on QueryBuilder<ExerciseActivityEntity, ExerciseActivityEntity, QSortBy> {
  QueryBuilder<ExerciseActivityEntity, ExerciseActivityEntity, QAfterSortBy>
      sortByCreatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdAt', Sort.asc);
    });
  }

  QueryBuilder<ExerciseActivityEntity, ExerciseActivityEntity, QAfterSortBy>
      sortByCreatedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdAt', Sort.desc);
    });
  }

  QueryBuilder<ExerciseActivityEntity, ExerciseActivityEntity, QAfterSortBy>
      sortByExternalId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'externalId', Sort.asc);
    });
  }

  QueryBuilder<ExerciseActivityEntity, ExerciseActivityEntity, QAfterSortBy>
      sortByExternalIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'externalId', Sort.desc);
    });
  }

  QueryBuilder<ExerciseActivityEntity, ExerciseActivityEntity, QAfterSortBy>
      sortByKeyVersion() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'keyVersion', Sort.asc);
    });
  }

  QueryBuilder<ExerciseActivityEntity, ExerciseActivityEntity, QAfterSortBy>
      sortByKeyVersionDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'keyVersion', Sort.desc);
    });
  }

  QueryBuilder<ExerciseActivityEntity, ExerciseActivityEntity, QAfterSortBy>
      sortByLocalDate() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'localDate', Sort.asc);
    });
  }

  QueryBuilder<ExerciseActivityEntity, ExerciseActivityEntity, QAfterSortBy>
      sortByLocalDateDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'localDate', Sort.desc);
    });
  }
}

extension ExerciseActivityEntityQuerySortThenBy on QueryBuilder<
    ExerciseActivityEntity, ExerciseActivityEntity, QSortThenBy> {
  QueryBuilder<ExerciseActivityEntity, ExerciseActivityEntity, QAfterSortBy>
      thenByCreatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdAt', Sort.asc);
    });
  }

  QueryBuilder<ExerciseActivityEntity, ExerciseActivityEntity, QAfterSortBy>
      thenByCreatedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdAt', Sort.desc);
    });
  }

  QueryBuilder<ExerciseActivityEntity, ExerciseActivityEntity, QAfterSortBy>
      thenByExternalId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'externalId', Sort.asc);
    });
  }

  QueryBuilder<ExerciseActivityEntity, ExerciseActivityEntity, QAfterSortBy>
      thenByExternalIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'externalId', Sort.desc);
    });
  }

  QueryBuilder<ExerciseActivityEntity, ExerciseActivityEntity, QAfterSortBy>
      thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<ExerciseActivityEntity, ExerciseActivityEntity, QAfterSortBy>
      thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<ExerciseActivityEntity, ExerciseActivityEntity, QAfterSortBy>
      thenByKeyVersion() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'keyVersion', Sort.asc);
    });
  }

  QueryBuilder<ExerciseActivityEntity, ExerciseActivityEntity, QAfterSortBy>
      thenByKeyVersionDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'keyVersion', Sort.desc);
    });
  }

  QueryBuilder<ExerciseActivityEntity, ExerciseActivityEntity, QAfterSortBy>
      thenByLocalDate() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'localDate', Sort.asc);
    });
  }

  QueryBuilder<ExerciseActivityEntity, ExerciseActivityEntity, QAfterSortBy>
      thenByLocalDateDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'localDate', Sort.desc);
    });
  }
}

extension ExerciseActivityEntityQueryWhereDistinct
    on QueryBuilder<ExerciseActivityEntity, ExerciseActivityEntity, QDistinct> {
  QueryBuilder<ExerciseActivityEntity, ExerciseActivityEntity, QDistinct>
      distinctByCipherText() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'cipherText');
    });
  }

  QueryBuilder<ExerciseActivityEntity, ExerciseActivityEntity, QDistinct>
      distinctByCreatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'createdAt');
    });
  }

  QueryBuilder<ExerciseActivityEntity, ExerciseActivityEntity, QDistinct>
      distinctByExternalId({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'externalId', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<ExerciseActivityEntity, ExerciseActivityEntity, QDistinct>
      distinctByKeyVersion() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'keyVersion');
    });
  }

  QueryBuilder<ExerciseActivityEntity, ExerciseActivityEntity, QDistinct>
      distinctByLocalDate({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'localDate', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<ExerciseActivityEntity, ExerciseActivityEntity, QDistinct>
      distinctByMac() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'mac');
    });
  }

  QueryBuilder<ExerciseActivityEntity, ExerciseActivityEntity, QDistinct>
      distinctByNonce() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'nonce');
    });
  }
}

extension ExerciseActivityEntityQueryProperty on QueryBuilder<
    ExerciseActivityEntity, ExerciseActivityEntity, QQueryProperty> {
  QueryBuilder<ExerciseActivityEntity, int, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<ExerciseActivityEntity, List<int>, QQueryOperations>
      cipherTextProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'cipherText');
    });
  }

  QueryBuilder<ExerciseActivityEntity, DateTime, QQueryOperations>
      createdAtProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'createdAt');
    });
  }

  QueryBuilder<ExerciseActivityEntity, String, QQueryOperations>
      externalIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'externalId');
    });
  }

  QueryBuilder<ExerciseActivityEntity, int, QQueryOperations>
      keyVersionProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'keyVersion');
    });
  }

  QueryBuilder<ExerciseActivityEntity, String, QQueryOperations>
      localDateProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'localDate');
    });
  }

  QueryBuilder<ExerciseActivityEntity, List<int>, QQueryOperations>
      macProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'mac');
    });
  }

  QueryBuilder<ExerciseActivityEntity, List<int>, QQueryOperations>
      nonceProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'nonce');
    });
  }
}

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

extension GetQuestCacheEntityCollection on Isar {
  IsarCollection<QuestCacheEntity> get questCacheEntitys => this.collection();
}

const QuestCacheEntitySchema = CollectionSchema(
  name: r'QuestCacheEntity',
  id: -3186529900414524338,
  properties: {
    r'cipherText': PropertySchema(
      id: 0,
      name: r'cipherText',
      type: IsarType.longList,
    ),
    r'keyVersion': PropertySchema(
      id: 1,
      name: r'keyVersion',
      type: IsarType.long,
    ),
    r'mac': PropertySchema(
      id: 2,
      name: r'mac',
      type: IsarType.longList,
    ),
    r'nonce': PropertySchema(
      id: 3,
      name: r'nonce',
      type: IsarType.longList,
    ),
    r'questId': PropertySchema(
      id: 4,
      name: r'questId',
      type: IsarType.string,
    ),
    r'syncState': PropertySchema(
      id: 5,
      name: r'syncState',
      type: IsarType.string,
    )
  },
  estimateSize: _questCacheEntityEstimateSize,
  serialize: _questCacheEntitySerialize,
  deserialize: _questCacheEntityDeserialize,
  deserializeProp: _questCacheEntityDeserializeProp,
  idName: r'id',
  indexes: {
    r'questId': IndexSchema(
      id: -312090079606683354,
      name: r'questId',
      unique: true,
      replace: true,
      properties: [
        IndexPropertySchema(
          name: r'questId',
          type: IndexType.hash,
          caseSensitive: true,
        )
      ],
    )
  },
  links: {},
  embeddedSchemas: {},
  getId: _questCacheEntityGetId,
  getLinks: _questCacheEntityGetLinks,
  attach: _questCacheEntityAttach,
  version: '3.4.1',
);

int _questCacheEntityEstimateSize(
  QuestCacheEntity object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  bytesCount += 3 + object.cipherText.length * 8;
  bytesCount += 3 + object.mac.length * 8;
  bytesCount += 3 + object.nonce.length * 8;
  bytesCount += 3 + object.questId.length * 3;
  bytesCount += 3 + object.syncState.length * 3;
  return bytesCount;
}

void _questCacheEntitySerialize(
  QuestCacheEntity object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeLongList(offsets[0], object.cipherText);
  writer.writeLong(offsets[1], object.keyVersion);
  writer.writeLongList(offsets[2], object.mac);
  writer.writeLongList(offsets[3], object.nonce);
  writer.writeString(offsets[4], object.questId);
  writer.writeString(offsets[5], object.syncState);
}

QuestCacheEntity _questCacheEntityDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = QuestCacheEntity();
  object.cipherText = reader.readLongList(offsets[0]) ?? [];
  object.id = id;
  object.keyVersion = reader.readLong(offsets[1]);
  object.mac = reader.readLongList(offsets[2]) ?? [];
  object.nonce = reader.readLongList(offsets[3]) ?? [];
  object.questId = reader.readString(offsets[4]);
  object.syncState = reader.readString(offsets[5]);
  return object;
}

P _questCacheEntityDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readLongList(offset) ?? []) as P;
    case 1:
      return (reader.readLong(offset)) as P;
    case 2:
      return (reader.readLongList(offset) ?? []) as P;
    case 3:
      return (reader.readLongList(offset) ?? []) as P;
    case 4:
      return (reader.readString(offset)) as P;
    case 5:
      return (reader.readString(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

Id _questCacheEntityGetId(QuestCacheEntity object) {
  return object.id;
}

List<IsarLinkBase<dynamic>> _questCacheEntityGetLinks(QuestCacheEntity object) {
  return [];
}

void _questCacheEntityAttach(
    IsarCollection<dynamic> col, Id id, QuestCacheEntity object) {
  object.id = id;
}

extension QuestCacheEntityByIndex on IsarCollection<QuestCacheEntity> {
  Future<QuestCacheEntity?> getByQuestId(String questId) {
    return getByIndex(r'questId', [questId]);
  }

  QuestCacheEntity? getByQuestIdSync(String questId) {
    return getByIndexSync(r'questId', [questId]);
  }

  Future<bool> deleteByQuestId(String questId) {
    return deleteByIndex(r'questId', [questId]);
  }

  bool deleteByQuestIdSync(String questId) {
    return deleteByIndexSync(r'questId', [questId]);
  }

  Future<List<QuestCacheEntity?>> getAllByQuestId(List<String> questIdValues) {
    final values = questIdValues.map((e) => [e]).toList();
    return getAllByIndex(r'questId', values);
  }

  List<QuestCacheEntity?> getAllByQuestIdSync(List<String> questIdValues) {
    final values = questIdValues.map((e) => [e]).toList();
    return getAllByIndexSync(r'questId', values);
  }

  Future<int> deleteAllByQuestId(List<String> questIdValues) {
    final values = questIdValues.map((e) => [e]).toList();
    return deleteAllByIndex(r'questId', values);
  }

  int deleteAllByQuestIdSync(List<String> questIdValues) {
    final values = questIdValues.map((e) => [e]).toList();
    return deleteAllByIndexSync(r'questId', values);
  }

  Future<Id> putByQuestId(QuestCacheEntity object) {
    return putByIndex(r'questId', object);
  }

  Id putByQuestIdSync(QuestCacheEntity object, {bool saveLinks = true}) {
    return putByIndexSync(r'questId', object, saveLinks: saveLinks);
  }

  Future<List<Id>> putAllByQuestId(List<QuestCacheEntity> objects) {
    return putAllByIndex(r'questId', objects);
  }

  List<Id> putAllByQuestIdSync(List<QuestCacheEntity> objects,
      {bool saveLinks = true}) {
    return putAllByIndexSync(r'questId', objects, saveLinks: saveLinks);
  }
}

extension QuestCacheEntityQueryWhereSort
    on QueryBuilder<QuestCacheEntity, QuestCacheEntity, QWhere> {
  QueryBuilder<QuestCacheEntity, QuestCacheEntity, QAfterWhere> anyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }
}

extension QuestCacheEntityQueryWhere
    on QueryBuilder<QuestCacheEntity, QuestCacheEntity, QWhereClause> {
  QueryBuilder<QuestCacheEntity, QuestCacheEntity, QAfterWhereClause> idEqualTo(
      Id id) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: id,
        upper: id,
      ));
    });
  }

  QueryBuilder<QuestCacheEntity, QuestCacheEntity, QAfterWhereClause>
      idNotEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(
              IdWhereClause.lessThan(upper: id, includeUpper: false),
            )
            .addWhereClause(
              IdWhereClause.greaterThan(lower: id, includeLower: false),
            );
      } else {
        return query
            .addWhereClause(
              IdWhereClause.greaterThan(lower: id, includeLower: false),
            )
            .addWhereClause(
              IdWhereClause.lessThan(upper: id, includeUpper: false),
            );
      }
    });
  }

  QueryBuilder<QuestCacheEntity, QuestCacheEntity, QAfterWhereClause>
      idGreaterThan(Id id, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: id, includeLower: include),
      );
    });
  }

  QueryBuilder<QuestCacheEntity, QuestCacheEntity, QAfterWhereClause>
      idLessThan(Id id, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: id, includeUpper: include),
      );
    });
  }

  QueryBuilder<QuestCacheEntity, QuestCacheEntity, QAfterWhereClause> idBetween(
    Id lowerId,
    Id upperId, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: lowerId,
        includeLower: includeLower,
        upper: upperId,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<QuestCacheEntity, QuestCacheEntity, QAfterWhereClause>
      questIdEqualTo(String questId) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.equalTo(
        indexName: r'questId',
        value: [questId],
      ));
    });
  }

  QueryBuilder<QuestCacheEntity, QuestCacheEntity, QAfterWhereClause>
      questIdNotEqualTo(String questId) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'questId',
              lower: [],
              upper: [questId],
              includeUpper: false,
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'questId',
              lower: [questId],
              includeLower: false,
              upper: [],
            ));
      } else {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'questId',
              lower: [questId],
              includeLower: false,
              upper: [],
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'questId',
              lower: [],
              upper: [questId],
              includeUpper: false,
            ));
      }
    });
  }
}

extension QuestCacheEntityQueryFilter
    on QueryBuilder<QuestCacheEntity, QuestCacheEntity, QFilterCondition> {
  QueryBuilder<QuestCacheEntity, QuestCacheEntity, QAfterFilterCondition>
      cipherTextElementEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'cipherText',
        value: value,
      ));
    });
  }

  QueryBuilder<QuestCacheEntity, QuestCacheEntity, QAfterFilterCondition>
      cipherTextElementGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'cipherText',
        value: value,
      ));
    });
  }

  QueryBuilder<QuestCacheEntity, QuestCacheEntity, QAfterFilterCondition>
      cipherTextElementLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'cipherText',
        value: value,
      ));
    });
  }

  QueryBuilder<QuestCacheEntity, QuestCacheEntity, QAfterFilterCondition>
      cipherTextElementBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'cipherText',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<QuestCacheEntity, QuestCacheEntity, QAfterFilterCondition>
      cipherTextLengthEqualTo(int length) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'cipherText',
        length,
        true,
        length,
        true,
      );
    });
  }

  QueryBuilder<QuestCacheEntity, QuestCacheEntity, QAfterFilterCondition>
      cipherTextIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'cipherText',
        0,
        true,
        0,
        true,
      );
    });
  }

  QueryBuilder<QuestCacheEntity, QuestCacheEntity, QAfterFilterCondition>
      cipherTextIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'cipherText',
        0,
        false,
        999999,
        true,
      );
    });
  }

  QueryBuilder<QuestCacheEntity, QuestCacheEntity, QAfterFilterCondition>
      cipherTextLengthLessThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'cipherText',
        0,
        true,
        length,
        include,
      );
    });
  }

  QueryBuilder<QuestCacheEntity, QuestCacheEntity, QAfterFilterCondition>
      cipherTextLengthGreaterThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'cipherText',
        length,
        include,
        999999,
        true,
      );
    });
  }

  QueryBuilder<QuestCacheEntity, QuestCacheEntity, QAfterFilterCondition>
      cipherTextLengthBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'cipherText',
        lower,
        includeLower,
        upper,
        includeUpper,
      );
    });
  }

  QueryBuilder<QuestCacheEntity, QuestCacheEntity, QAfterFilterCondition>
      idEqualTo(Id value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<QuestCacheEntity, QuestCacheEntity, QAfterFilterCondition>
      idGreaterThan(
    Id value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<QuestCacheEntity, QuestCacheEntity, QAfterFilterCondition>
      idLessThan(
    Id value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<QuestCacheEntity, QuestCacheEntity, QAfterFilterCondition>
      idBetween(
    Id lower,
    Id upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'id',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<QuestCacheEntity, QuestCacheEntity, QAfterFilterCondition>
      keyVersionEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'keyVersion',
        value: value,
      ));
    });
  }

  QueryBuilder<QuestCacheEntity, QuestCacheEntity, QAfterFilterCondition>
      keyVersionGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'keyVersion',
        value: value,
      ));
    });
  }

  QueryBuilder<QuestCacheEntity, QuestCacheEntity, QAfterFilterCondition>
      keyVersionLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'keyVersion',
        value: value,
      ));
    });
  }

  QueryBuilder<QuestCacheEntity, QuestCacheEntity, QAfterFilterCondition>
      keyVersionBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'keyVersion',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<QuestCacheEntity, QuestCacheEntity, QAfterFilterCondition>
      macElementEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'mac',
        value: value,
      ));
    });
  }

  QueryBuilder<QuestCacheEntity, QuestCacheEntity, QAfterFilterCondition>
      macElementGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'mac',
        value: value,
      ));
    });
  }

  QueryBuilder<QuestCacheEntity, QuestCacheEntity, QAfterFilterCondition>
      macElementLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'mac',
        value: value,
      ));
    });
  }

  QueryBuilder<QuestCacheEntity, QuestCacheEntity, QAfterFilterCondition>
      macElementBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'mac',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<QuestCacheEntity, QuestCacheEntity, QAfterFilterCondition>
      macLengthEqualTo(int length) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'mac',
        length,
        true,
        length,
        true,
      );
    });
  }

  QueryBuilder<QuestCacheEntity, QuestCacheEntity, QAfterFilterCondition>
      macIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'mac',
        0,
        true,
        0,
        true,
      );
    });
  }

  QueryBuilder<QuestCacheEntity, QuestCacheEntity, QAfterFilterCondition>
      macIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'mac',
        0,
        false,
        999999,
        true,
      );
    });
  }

  QueryBuilder<QuestCacheEntity, QuestCacheEntity, QAfterFilterCondition>
      macLengthLessThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'mac',
        0,
        true,
        length,
        include,
      );
    });
  }

  QueryBuilder<QuestCacheEntity, QuestCacheEntity, QAfterFilterCondition>
      macLengthGreaterThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'mac',
        length,
        include,
        999999,
        true,
      );
    });
  }

  QueryBuilder<QuestCacheEntity, QuestCacheEntity, QAfterFilterCondition>
      macLengthBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'mac',
        lower,
        includeLower,
        upper,
        includeUpper,
      );
    });
  }

  QueryBuilder<QuestCacheEntity, QuestCacheEntity, QAfterFilterCondition>
      nonceElementEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'nonce',
        value: value,
      ));
    });
  }

  QueryBuilder<QuestCacheEntity, QuestCacheEntity, QAfterFilterCondition>
      nonceElementGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'nonce',
        value: value,
      ));
    });
  }

  QueryBuilder<QuestCacheEntity, QuestCacheEntity, QAfterFilterCondition>
      nonceElementLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'nonce',
        value: value,
      ));
    });
  }

  QueryBuilder<QuestCacheEntity, QuestCacheEntity, QAfterFilterCondition>
      nonceElementBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'nonce',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<QuestCacheEntity, QuestCacheEntity, QAfterFilterCondition>
      nonceLengthEqualTo(int length) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'nonce',
        length,
        true,
        length,
        true,
      );
    });
  }

  QueryBuilder<QuestCacheEntity, QuestCacheEntity, QAfterFilterCondition>
      nonceIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'nonce',
        0,
        true,
        0,
        true,
      );
    });
  }

  QueryBuilder<QuestCacheEntity, QuestCacheEntity, QAfterFilterCondition>
      nonceIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'nonce',
        0,
        false,
        999999,
        true,
      );
    });
  }

  QueryBuilder<QuestCacheEntity, QuestCacheEntity, QAfterFilterCondition>
      nonceLengthLessThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'nonce',
        0,
        true,
        length,
        include,
      );
    });
  }

  QueryBuilder<QuestCacheEntity, QuestCacheEntity, QAfterFilterCondition>
      nonceLengthGreaterThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'nonce',
        length,
        include,
        999999,
        true,
      );
    });
  }

  QueryBuilder<QuestCacheEntity, QuestCacheEntity, QAfterFilterCondition>
      nonceLengthBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'nonce',
        lower,
        includeLower,
        upper,
        includeUpper,
      );
    });
  }

  QueryBuilder<QuestCacheEntity, QuestCacheEntity, QAfterFilterCondition>
      questIdEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'questId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<QuestCacheEntity, QuestCacheEntity, QAfterFilterCondition>
      questIdGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'questId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<QuestCacheEntity, QuestCacheEntity, QAfterFilterCondition>
      questIdLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'questId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<QuestCacheEntity, QuestCacheEntity, QAfterFilterCondition>
      questIdBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'questId',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<QuestCacheEntity, QuestCacheEntity, QAfterFilterCondition>
      questIdStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'questId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<QuestCacheEntity, QuestCacheEntity, QAfterFilterCondition>
      questIdEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'questId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<QuestCacheEntity, QuestCacheEntity, QAfterFilterCondition>
      questIdContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'questId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<QuestCacheEntity, QuestCacheEntity, QAfterFilterCondition>
      questIdMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'questId',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<QuestCacheEntity, QuestCacheEntity, QAfterFilterCondition>
      questIdIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'questId',
        value: '',
      ));
    });
  }

  QueryBuilder<QuestCacheEntity, QuestCacheEntity, QAfterFilterCondition>
      questIdIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'questId',
        value: '',
      ));
    });
  }

  QueryBuilder<QuestCacheEntity, QuestCacheEntity, QAfterFilterCondition>
      syncStateEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'syncState',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<QuestCacheEntity, QuestCacheEntity, QAfterFilterCondition>
      syncStateGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'syncState',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<QuestCacheEntity, QuestCacheEntity, QAfterFilterCondition>
      syncStateLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'syncState',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<QuestCacheEntity, QuestCacheEntity, QAfterFilterCondition>
      syncStateBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'syncState',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<QuestCacheEntity, QuestCacheEntity, QAfterFilterCondition>
      syncStateStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'syncState',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<QuestCacheEntity, QuestCacheEntity, QAfterFilterCondition>
      syncStateEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'syncState',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<QuestCacheEntity, QuestCacheEntity, QAfterFilterCondition>
      syncStateContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'syncState',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<QuestCacheEntity, QuestCacheEntity, QAfterFilterCondition>
      syncStateMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'syncState',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<QuestCacheEntity, QuestCacheEntity, QAfterFilterCondition>
      syncStateIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'syncState',
        value: '',
      ));
    });
  }

  QueryBuilder<QuestCacheEntity, QuestCacheEntity, QAfterFilterCondition>
      syncStateIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'syncState',
        value: '',
      ));
    });
  }
}

extension QuestCacheEntityQueryObject
    on QueryBuilder<QuestCacheEntity, QuestCacheEntity, QFilterCondition> {}

extension QuestCacheEntityQueryLinks
    on QueryBuilder<QuestCacheEntity, QuestCacheEntity, QFilterCondition> {}

extension QuestCacheEntityQuerySortBy
    on QueryBuilder<QuestCacheEntity, QuestCacheEntity, QSortBy> {
  QueryBuilder<QuestCacheEntity, QuestCacheEntity, QAfterSortBy>
      sortByKeyVersion() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'keyVersion', Sort.asc);
    });
  }

  QueryBuilder<QuestCacheEntity, QuestCacheEntity, QAfterSortBy>
      sortByKeyVersionDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'keyVersion', Sort.desc);
    });
  }

  QueryBuilder<QuestCacheEntity, QuestCacheEntity, QAfterSortBy>
      sortByQuestId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'questId', Sort.asc);
    });
  }

  QueryBuilder<QuestCacheEntity, QuestCacheEntity, QAfterSortBy>
      sortByQuestIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'questId', Sort.desc);
    });
  }

  QueryBuilder<QuestCacheEntity, QuestCacheEntity, QAfterSortBy>
      sortBySyncState() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'syncState', Sort.asc);
    });
  }

  QueryBuilder<QuestCacheEntity, QuestCacheEntity, QAfterSortBy>
      sortBySyncStateDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'syncState', Sort.desc);
    });
  }
}

extension QuestCacheEntityQuerySortThenBy
    on QueryBuilder<QuestCacheEntity, QuestCacheEntity, QSortThenBy> {
  QueryBuilder<QuestCacheEntity, QuestCacheEntity, QAfterSortBy> thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<QuestCacheEntity, QuestCacheEntity, QAfterSortBy>
      thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<QuestCacheEntity, QuestCacheEntity, QAfterSortBy>
      thenByKeyVersion() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'keyVersion', Sort.asc);
    });
  }

  QueryBuilder<QuestCacheEntity, QuestCacheEntity, QAfterSortBy>
      thenByKeyVersionDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'keyVersion', Sort.desc);
    });
  }

  QueryBuilder<QuestCacheEntity, QuestCacheEntity, QAfterSortBy>
      thenByQuestId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'questId', Sort.asc);
    });
  }

  QueryBuilder<QuestCacheEntity, QuestCacheEntity, QAfterSortBy>
      thenByQuestIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'questId', Sort.desc);
    });
  }

  QueryBuilder<QuestCacheEntity, QuestCacheEntity, QAfterSortBy>
      thenBySyncState() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'syncState', Sort.asc);
    });
  }

  QueryBuilder<QuestCacheEntity, QuestCacheEntity, QAfterSortBy>
      thenBySyncStateDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'syncState', Sort.desc);
    });
  }
}

extension QuestCacheEntityQueryWhereDistinct
    on QueryBuilder<QuestCacheEntity, QuestCacheEntity, QDistinct> {
  QueryBuilder<QuestCacheEntity, QuestCacheEntity, QDistinct>
      distinctByCipherText() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'cipherText');
    });
  }

  QueryBuilder<QuestCacheEntity, QuestCacheEntity, QDistinct>
      distinctByKeyVersion() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'keyVersion');
    });
  }

  QueryBuilder<QuestCacheEntity, QuestCacheEntity, QDistinct> distinctByMac() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'mac');
    });
  }

  QueryBuilder<QuestCacheEntity, QuestCacheEntity, QDistinct>
      distinctByNonce() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'nonce');
    });
  }

  QueryBuilder<QuestCacheEntity, QuestCacheEntity, QDistinct> distinctByQuestId(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'questId', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<QuestCacheEntity, QuestCacheEntity, QDistinct>
      distinctBySyncState({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'syncState', caseSensitive: caseSensitive);
    });
  }
}

extension QuestCacheEntityQueryProperty
    on QueryBuilder<QuestCacheEntity, QuestCacheEntity, QQueryProperty> {
  QueryBuilder<QuestCacheEntity, int, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<QuestCacheEntity, List<int>, QQueryOperations>
      cipherTextProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'cipherText');
    });
  }

  QueryBuilder<QuestCacheEntity, int, QQueryOperations> keyVersionProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'keyVersion');
    });
  }

  QueryBuilder<QuestCacheEntity, List<int>, QQueryOperations> macProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'mac');
    });
  }

  QueryBuilder<QuestCacheEntity, List<int>, QQueryOperations> nonceProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'nonce');
    });
  }

  QueryBuilder<QuestCacheEntity, String, QQueryOperations> questIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'questId');
    });
  }

  QueryBuilder<QuestCacheEntity, String, QQueryOperations> syncStateProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'syncState');
    });
  }
}

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

extension GetScarabTransactionEntityCollection on Isar {
  IsarCollection<ScarabTransactionEntity> get scarabTransactionEntitys =>
      this.collection();
}

const ScarabTransactionEntitySchema = CollectionSchema(
  name: r'ScarabTransactionEntity',
  id: 5068549881691554614,
  properties: {
    r'amount': PropertySchema(
      id: 0,
      name: r'amount',
      type: IsarType.long,
    ),
    r'completedAt': PropertySchema(
      id: 1,
      name: r'completedAt',
      type: IsarType.dateTime,
    ),
    r'externalId': PropertySchema(
      id: 2,
      name: r'externalId',
      type: IsarType.string,
    ),
    r'idempotencyKey': PropertySchema(
      id: 3,
      name: r'idempotencyKey',
      type: IsarType.string,
    ),
    r'reason': PropertySchema(
      id: 4,
      name: r'reason',
      type: IsarType.string,
    )
  },
  estimateSize: _scarabTransactionEntityEstimateSize,
  serialize: _scarabTransactionEntitySerialize,
  deserialize: _scarabTransactionEntityDeserialize,
  deserializeProp: _scarabTransactionEntityDeserializeProp,
  idName: r'id',
  indexes: {
    r'externalId': IndexSchema(
      id: 8629824136592255998,
      name: r'externalId',
      unique: true,
      replace: true,
      properties: [
        IndexPropertySchema(
          name: r'externalId',
          type: IndexType.hash,
          caseSensitive: true,
        )
      ],
    ),
    r'idempotencyKey': IndexSchema(
      id: 6522471565226449816,
      name: r'idempotencyKey',
      unique: true,
      replace: true,
      properties: [
        IndexPropertySchema(
          name: r'idempotencyKey',
          type: IndexType.hash,
          caseSensitive: true,
        )
      ],
    )
  },
  links: {},
  embeddedSchemas: {},
  getId: _scarabTransactionEntityGetId,
  getLinks: _scarabTransactionEntityGetLinks,
  attach: _scarabTransactionEntityAttach,
  version: '3.4.1',
);

int _scarabTransactionEntityEstimateSize(
  ScarabTransactionEntity object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  bytesCount += 3 + object.externalId.length * 3;
  bytesCount += 3 + object.idempotencyKey.length * 3;
  bytesCount += 3 + object.reason.length * 3;
  return bytesCount;
}

void _scarabTransactionEntitySerialize(
  ScarabTransactionEntity object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeLong(offsets[0], object.amount);
  writer.writeDateTime(offsets[1], object.completedAt);
  writer.writeString(offsets[2], object.externalId);
  writer.writeString(offsets[3], object.idempotencyKey);
  writer.writeString(offsets[4], object.reason);
}

ScarabTransactionEntity _scarabTransactionEntityDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = ScarabTransactionEntity();
  object.amount = reader.readLong(offsets[0]);
  object.completedAt = reader.readDateTime(offsets[1]);
  object.externalId = reader.readString(offsets[2]);
  object.id = id;
  object.idempotencyKey = reader.readString(offsets[3]);
  object.reason = reader.readString(offsets[4]);
  return object;
}

P _scarabTransactionEntityDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readLong(offset)) as P;
    case 1:
      return (reader.readDateTime(offset)) as P;
    case 2:
      return (reader.readString(offset)) as P;
    case 3:
      return (reader.readString(offset)) as P;
    case 4:
      return (reader.readString(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

Id _scarabTransactionEntityGetId(ScarabTransactionEntity object) {
  return object.id;
}

List<IsarLinkBase<dynamic>> _scarabTransactionEntityGetLinks(
    ScarabTransactionEntity object) {
  return [];
}

void _scarabTransactionEntityAttach(
    IsarCollection<dynamic> col, Id id, ScarabTransactionEntity object) {
  object.id = id;
}

extension ScarabTransactionEntityByIndex
    on IsarCollection<ScarabTransactionEntity> {
  Future<ScarabTransactionEntity?> getByExternalId(String externalId) {
    return getByIndex(r'externalId', [externalId]);
  }

  ScarabTransactionEntity? getByExternalIdSync(String externalId) {
    return getByIndexSync(r'externalId', [externalId]);
  }

  Future<bool> deleteByExternalId(String externalId) {
    return deleteByIndex(r'externalId', [externalId]);
  }

  bool deleteByExternalIdSync(String externalId) {
    return deleteByIndexSync(r'externalId', [externalId]);
  }

  Future<List<ScarabTransactionEntity?>> getAllByExternalId(
      List<String> externalIdValues) {
    final values = externalIdValues.map((e) => [e]).toList();
    return getAllByIndex(r'externalId', values);
  }

  List<ScarabTransactionEntity?> getAllByExternalIdSync(
      List<String> externalIdValues) {
    final values = externalIdValues.map((e) => [e]).toList();
    return getAllByIndexSync(r'externalId', values);
  }

  Future<int> deleteAllByExternalId(List<String> externalIdValues) {
    final values = externalIdValues.map((e) => [e]).toList();
    return deleteAllByIndex(r'externalId', values);
  }

  int deleteAllByExternalIdSync(List<String> externalIdValues) {
    final values = externalIdValues.map((e) => [e]).toList();
    return deleteAllByIndexSync(r'externalId', values);
  }

  Future<Id> putByExternalId(ScarabTransactionEntity object) {
    return putByIndex(r'externalId', object);
  }

  Id putByExternalIdSync(ScarabTransactionEntity object,
      {bool saveLinks = true}) {
    return putByIndexSync(r'externalId', object, saveLinks: saveLinks);
  }

  Future<List<Id>> putAllByExternalId(List<ScarabTransactionEntity> objects) {
    return putAllByIndex(r'externalId', objects);
  }

  List<Id> putAllByExternalIdSync(List<ScarabTransactionEntity> objects,
      {bool saveLinks = true}) {
    return putAllByIndexSync(r'externalId', objects, saveLinks: saveLinks);
  }

  Future<ScarabTransactionEntity?> getByIdempotencyKey(String idempotencyKey) {
    return getByIndex(r'idempotencyKey', [idempotencyKey]);
  }

  ScarabTransactionEntity? getByIdempotencyKeySync(String idempotencyKey) {
    return getByIndexSync(r'idempotencyKey', [idempotencyKey]);
  }

  Future<bool> deleteByIdempotencyKey(String idempotencyKey) {
    return deleteByIndex(r'idempotencyKey', [idempotencyKey]);
  }

  bool deleteByIdempotencyKeySync(String idempotencyKey) {
    return deleteByIndexSync(r'idempotencyKey', [idempotencyKey]);
  }

  Future<List<ScarabTransactionEntity?>> getAllByIdempotencyKey(
      List<String> idempotencyKeyValues) {
    final values = idempotencyKeyValues.map((e) => [e]).toList();
    return getAllByIndex(r'idempotencyKey', values);
  }

  List<ScarabTransactionEntity?> getAllByIdempotencyKeySync(
      List<String> idempotencyKeyValues) {
    final values = idempotencyKeyValues.map((e) => [e]).toList();
    return getAllByIndexSync(r'idempotencyKey', values);
  }

  Future<int> deleteAllByIdempotencyKey(List<String> idempotencyKeyValues) {
    final values = idempotencyKeyValues.map((e) => [e]).toList();
    return deleteAllByIndex(r'idempotencyKey', values);
  }

  int deleteAllByIdempotencyKeySync(List<String> idempotencyKeyValues) {
    final values = idempotencyKeyValues.map((e) => [e]).toList();
    return deleteAllByIndexSync(r'idempotencyKey', values);
  }

  Future<Id> putByIdempotencyKey(ScarabTransactionEntity object) {
    return putByIndex(r'idempotencyKey', object);
  }

  Id putByIdempotencyKeySync(ScarabTransactionEntity object,
      {bool saveLinks = true}) {
    return putByIndexSync(r'idempotencyKey', object, saveLinks: saveLinks);
  }

  Future<List<Id>> putAllByIdempotencyKey(
      List<ScarabTransactionEntity> objects) {
    return putAllByIndex(r'idempotencyKey', objects);
  }

  List<Id> putAllByIdempotencyKeySync(List<ScarabTransactionEntity> objects,
      {bool saveLinks = true}) {
    return putAllByIndexSync(r'idempotencyKey', objects, saveLinks: saveLinks);
  }
}

extension ScarabTransactionEntityQueryWhereSort
    on QueryBuilder<ScarabTransactionEntity, ScarabTransactionEntity, QWhere> {
  QueryBuilder<ScarabTransactionEntity, ScarabTransactionEntity, QAfterWhere>
      anyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }
}

extension ScarabTransactionEntityQueryWhere on QueryBuilder<
    ScarabTransactionEntity, ScarabTransactionEntity, QWhereClause> {
  QueryBuilder<ScarabTransactionEntity, ScarabTransactionEntity,
      QAfterWhereClause> idEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: id,
        upper: id,
      ));
    });
  }

  QueryBuilder<ScarabTransactionEntity, ScarabTransactionEntity,
      QAfterWhereClause> idNotEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(
              IdWhereClause.lessThan(upper: id, includeUpper: false),
            )
            .addWhereClause(
              IdWhereClause.greaterThan(lower: id, includeLower: false),
            );
      } else {
        return query
            .addWhereClause(
              IdWhereClause.greaterThan(lower: id, includeLower: false),
            )
            .addWhereClause(
              IdWhereClause.lessThan(upper: id, includeUpper: false),
            );
      }
    });
  }

  QueryBuilder<ScarabTransactionEntity, ScarabTransactionEntity,
      QAfterWhereClause> idGreaterThan(Id id, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: id, includeLower: include),
      );
    });
  }

  QueryBuilder<ScarabTransactionEntity, ScarabTransactionEntity,
      QAfterWhereClause> idLessThan(Id id, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: id, includeUpper: include),
      );
    });
  }

  QueryBuilder<ScarabTransactionEntity, ScarabTransactionEntity,
      QAfterWhereClause> idBetween(
    Id lowerId,
    Id upperId, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: lowerId,
        includeLower: includeLower,
        upper: upperId,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<ScarabTransactionEntity, ScarabTransactionEntity,
      QAfterWhereClause> externalIdEqualTo(String externalId) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.equalTo(
        indexName: r'externalId',
        value: [externalId],
      ));
    });
  }

  QueryBuilder<ScarabTransactionEntity, ScarabTransactionEntity,
      QAfterWhereClause> externalIdNotEqualTo(String externalId) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'externalId',
              lower: [],
              upper: [externalId],
              includeUpper: false,
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'externalId',
              lower: [externalId],
              includeLower: false,
              upper: [],
            ));
      } else {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'externalId',
              lower: [externalId],
              includeLower: false,
              upper: [],
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'externalId',
              lower: [],
              upper: [externalId],
              includeUpper: false,
            ));
      }
    });
  }

  QueryBuilder<ScarabTransactionEntity, ScarabTransactionEntity,
      QAfterWhereClause> idempotencyKeyEqualTo(String idempotencyKey) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.equalTo(
        indexName: r'idempotencyKey',
        value: [idempotencyKey],
      ));
    });
  }

  QueryBuilder<ScarabTransactionEntity, ScarabTransactionEntity,
      QAfterWhereClause> idempotencyKeyNotEqualTo(String idempotencyKey) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'idempotencyKey',
              lower: [],
              upper: [idempotencyKey],
              includeUpper: false,
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'idempotencyKey',
              lower: [idempotencyKey],
              includeLower: false,
              upper: [],
            ));
      } else {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'idempotencyKey',
              lower: [idempotencyKey],
              includeLower: false,
              upper: [],
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'idempotencyKey',
              lower: [],
              upper: [idempotencyKey],
              includeUpper: false,
            ));
      }
    });
  }
}

extension ScarabTransactionEntityQueryFilter on QueryBuilder<
    ScarabTransactionEntity, ScarabTransactionEntity, QFilterCondition> {
  QueryBuilder<ScarabTransactionEntity, ScarabTransactionEntity,
      QAfterFilterCondition> amountEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'amount',
        value: value,
      ));
    });
  }

  QueryBuilder<ScarabTransactionEntity, ScarabTransactionEntity,
      QAfterFilterCondition> amountGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'amount',
        value: value,
      ));
    });
  }

  QueryBuilder<ScarabTransactionEntity, ScarabTransactionEntity,
      QAfterFilterCondition> amountLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'amount',
        value: value,
      ));
    });
  }

  QueryBuilder<ScarabTransactionEntity, ScarabTransactionEntity,
      QAfterFilterCondition> amountBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'amount',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<ScarabTransactionEntity, ScarabTransactionEntity,
      QAfterFilterCondition> completedAtEqualTo(DateTime value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'completedAt',
        value: value,
      ));
    });
  }

  QueryBuilder<ScarabTransactionEntity, ScarabTransactionEntity,
      QAfterFilterCondition> completedAtGreaterThan(
    DateTime value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'completedAt',
        value: value,
      ));
    });
  }

  QueryBuilder<ScarabTransactionEntity, ScarabTransactionEntity,
      QAfterFilterCondition> completedAtLessThan(
    DateTime value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'completedAt',
        value: value,
      ));
    });
  }

  QueryBuilder<ScarabTransactionEntity, ScarabTransactionEntity,
      QAfterFilterCondition> completedAtBetween(
    DateTime lower,
    DateTime upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'completedAt',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<ScarabTransactionEntity, ScarabTransactionEntity,
      QAfterFilterCondition> externalIdEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'externalId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ScarabTransactionEntity, ScarabTransactionEntity,
      QAfterFilterCondition> externalIdGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'externalId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ScarabTransactionEntity, ScarabTransactionEntity,
      QAfterFilterCondition> externalIdLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'externalId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ScarabTransactionEntity, ScarabTransactionEntity,
      QAfterFilterCondition> externalIdBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'externalId',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ScarabTransactionEntity, ScarabTransactionEntity,
      QAfterFilterCondition> externalIdStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'externalId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ScarabTransactionEntity, ScarabTransactionEntity,
      QAfterFilterCondition> externalIdEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'externalId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ScarabTransactionEntity, ScarabTransactionEntity,
          QAfterFilterCondition>
      externalIdContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'externalId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ScarabTransactionEntity, ScarabTransactionEntity,
          QAfterFilterCondition>
      externalIdMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'externalId',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ScarabTransactionEntity, ScarabTransactionEntity,
      QAfterFilterCondition> externalIdIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'externalId',
        value: '',
      ));
    });
  }

  QueryBuilder<ScarabTransactionEntity, ScarabTransactionEntity,
      QAfterFilterCondition> externalIdIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'externalId',
        value: '',
      ));
    });
  }

  QueryBuilder<ScarabTransactionEntity, ScarabTransactionEntity,
      QAfterFilterCondition> idEqualTo(Id value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<ScarabTransactionEntity, ScarabTransactionEntity,
      QAfterFilterCondition> idGreaterThan(
    Id value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<ScarabTransactionEntity, ScarabTransactionEntity,
      QAfterFilterCondition> idLessThan(
    Id value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<ScarabTransactionEntity, ScarabTransactionEntity,
      QAfterFilterCondition> idBetween(
    Id lower,
    Id upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'id',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<ScarabTransactionEntity, ScarabTransactionEntity,
      QAfterFilterCondition> idempotencyKeyEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'idempotencyKey',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ScarabTransactionEntity, ScarabTransactionEntity,
      QAfterFilterCondition> idempotencyKeyGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'idempotencyKey',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ScarabTransactionEntity, ScarabTransactionEntity,
      QAfterFilterCondition> idempotencyKeyLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'idempotencyKey',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ScarabTransactionEntity, ScarabTransactionEntity,
      QAfterFilterCondition> idempotencyKeyBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'idempotencyKey',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ScarabTransactionEntity, ScarabTransactionEntity,
      QAfterFilterCondition> idempotencyKeyStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'idempotencyKey',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ScarabTransactionEntity, ScarabTransactionEntity,
      QAfterFilterCondition> idempotencyKeyEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'idempotencyKey',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ScarabTransactionEntity, ScarabTransactionEntity,
          QAfterFilterCondition>
      idempotencyKeyContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'idempotencyKey',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ScarabTransactionEntity, ScarabTransactionEntity,
          QAfterFilterCondition>
      idempotencyKeyMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'idempotencyKey',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ScarabTransactionEntity, ScarabTransactionEntity,
      QAfterFilterCondition> idempotencyKeyIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'idempotencyKey',
        value: '',
      ));
    });
  }

  QueryBuilder<ScarabTransactionEntity, ScarabTransactionEntity,
      QAfterFilterCondition> idempotencyKeyIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'idempotencyKey',
        value: '',
      ));
    });
  }

  QueryBuilder<ScarabTransactionEntity, ScarabTransactionEntity,
      QAfterFilterCondition> reasonEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'reason',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ScarabTransactionEntity, ScarabTransactionEntity,
      QAfterFilterCondition> reasonGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'reason',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ScarabTransactionEntity, ScarabTransactionEntity,
      QAfterFilterCondition> reasonLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'reason',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ScarabTransactionEntity, ScarabTransactionEntity,
      QAfterFilterCondition> reasonBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'reason',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ScarabTransactionEntity, ScarabTransactionEntity,
      QAfterFilterCondition> reasonStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'reason',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ScarabTransactionEntity, ScarabTransactionEntity,
      QAfterFilterCondition> reasonEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'reason',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ScarabTransactionEntity, ScarabTransactionEntity,
          QAfterFilterCondition>
      reasonContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'reason',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ScarabTransactionEntity, ScarabTransactionEntity,
          QAfterFilterCondition>
      reasonMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'reason',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ScarabTransactionEntity, ScarabTransactionEntity,
      QAfterFilterCondition> reasonIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'reason',
        value: '',
      ));
    });
  }

  QueryBuilder<ScarabTransactionEntity, ScarabTransactionEntity,
      QAfterFilterCondition> reasonIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'reason',
        value: '',
      ));
    });
  }
}

extension ScarabTransactionEntityQueryObject on QueryBuilder<
    ScarabTransactionEntity, ScarabTransactionEntity, QFilterCondition> {}

extension ScarabTransactionEntityQueryLinks on QueryBuilder<
    ScarabTransactionEntity, ScarabTransactionEntity, QFilterCondition> {}

extension ScarabTransactionEntityQuerySortBy
    on QueryBuilder<ScarabTransactionEntity, ScarabTransactionEntity, QSortBy> {
  QueryBuilder<ScarabTransactionEntity, ScarabTransactionEntity, QAfterSortBy>
      sortByAmount() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'amount', Sort.asc);
    });
  }

  QueryBuilder<ScarabTransactionEntity, ScarabTransactionEntity, QAfterSortBy>
      sortByAmountDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'amount', Sort.desc);
    });
  }

  QueryBuilder<ScarabTransactionEntity, ScarabTransactionEntity, QAfterSortBy>
      sortByCompletedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'completedAt', Sort.asc);
    });
  }

  QueryBuilder<ScarabTransactionEntity, ScarabTransactionEntity, QAfterSortBy>
      sortByCompletedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'completedAt', Sort.desc);
    });
  }

  QueryBuilder<ScarabTransactionEntity, ScarabTransactionEntity, QAfterSortBy>
      sortByExternalId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'externalId', Sort.asc);
    });
  }

  QueryBuilder<ScarabTransactionEntity, ScarabTransactionEntity, QAfterSortBy>
      sortByExternalIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'externalId', Sort.desc);
    });
  }

  QueryBuilder<ScarabTransactionEntity, ScarabTransactionEntity, QAfterSortBy>
      sortByIdempotencyKey() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'idempotencyKey', Sort.asc);
    });
  }

  QueryBuilder<ScarabTransactionEntity, ScarabTransactionEntity, QAfterSortBy>
      sortByIdempotencyKeyDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'idempotencyKey', Sort.desc);
    });
  }

  QueryBuilder<ScarabTransactionEntity, ScarabTransactionEntity, QAfterSortBy>
      sortByReason() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'reason', Sort.asc);
    });
  }

  QueryBuilder<ScarabTransactionEntity, ScarabTransactionEntity, QAfterSortBy>
      sortByReasonDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'reason', Sort.desc);
    });
  }
}

extension ScarabTransactionEntityQuerySortThenBy on QueryBuilder<
    ScarabTransactionEntity, ScarabTransactionEntity, QSortThenBy> {
  QueryBuilder<ScarabTransactionEntity, ScarabTransactionEntity, QAfterSortBy>
      thenByAmount() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'amount', Sort.asc);
    });
  }

  QueryBuilder<ScarabTransactionEntity, ScarabTransactionEntity, QAfterSortBy>
      thenByAmountDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'amount', Sort.desc);
    });
  }

  QueryBuilder<ScarabTransactionEntity, ScarabTransactionEntity, QAfterSortBy>
      thenByCompletedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'completedAt', Sort.asc);
    });
  }

  QueryBuilder<ScarabTransactionEntity, ScarabTransactionEntity, QAfterSortBy>
      thenByCompletedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'completedAt', Sort.desc);
    });
  }

  QueryBuilder<ScarabTransactionEntity, ScarabTransactionEntity, QAfterSortBy>
      thenByExternalId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'externalId', Sort.asc);
    });
  }

  QueryBuilder<ScarabTransactionEntity, ScarabTransactionEntity, QAfterSortBy>
      thenByExternalIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'externalId', Sort.desc);
    });
  }

  QueryBuilder<ScarabTransactionEntity, ScarabTransactionEntity, QAfterSortBy>
      thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<ScarabTransactionEntity, ScarabTransactionEntity, QAfterSortBy>
      thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<ScarabTransactionEntity, ScarabTransactionEntity, QAfterSortBy>
      thenByIdempotencyKey() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'idempotencyKey', Sort.asc);
    });
  }

  QueryBuilder<ScarabTransactionEntity, ScarabTransactionEntity, QAfterSortBy>
      thenByIdempotencyKeyDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'idempotencyKey', Sort.desc);
    });
  }

  QueryBuilder<ScarabTransactionEntity, ScarabTransactionEntity, QAfterSortBy>
      thenByReason() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'reason', Sort.asc);
    });
  }

  QueryBuilder<ScarabTransactionEntity, ScarabTransactionEntity, QAfterSortBy>
      thenByReasonDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'reason', Sort.desc);
    });
  }
}

extension ScarabTransactionEntityQueryWhereDistinct on QueryBuilder<
    ScarabTransactionEntity, ScarabTransactionEntity, QDistinct> {
  QueryBuilder<ScarabTransactionEntity, ScarabTransactionEntity, QDistinct>
      distinctByAmount() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'amount');
    });
  }

  QueryBuilder<ScarabTransactionEntity, ScarabTransactionEntity, QDistinct>
      distinctByCompletedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'completedAt');
    });
  }

  QueryBuilder<ScarabTransactionEntity, ScarabTransactionEntity, QDistinct>
      distinctByExternalId({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'externalId', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<ScarabTransactionEntity, ScarabTransactionEntity, QDistinct>
      distinctByIdempotencyKey({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'idempotencyKey',
          caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<ScarabTransactionEntity, ScarabTransactionEntity, QDistinct>
      distinctByReason({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'reason', caseSensitive: caseSensitive);
    });
  }
}

extension ScarabTransactionEntityQueryProperty on QueryBuilder<
    ScarabTransactionEntity, ScarabTransactionEntity, QQueryProperty> {
  QueryBuilder<ScarabTransactionEntity, int, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<ScarabTransactionEntity, int, QQueryOperations>
      amountProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'amount');
    });
  }

  QueryBuilder<ScarabTransactionEntity, DateTime, QQueryOperations>
      completedAtProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'completedAt');
    });
  }

  QueryBuilder<ScarabTransactionEntity, String, QQueryOperations>
      externalIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'externalId');
    });
  }

  QueryBuilder<ScarabTransactionEntity, String, QQueryOperations>
      idempotencyKeyProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'idempotencyKey');
    });
  }

  QueryBuilder<ScarabTransactionEntity, String, QQueryOperations>
      reasonProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'reason');
    });
  }
}

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

extension GetRewardCatalogItemOwnershipEntityCollection on Isar {
  IsarCollection<RewardCatalogItemOwnershipEntity>
      get rewardCatalogItemOwnershipEntitys => this.collection();
}

const RewardCatalogItemOwnershipEntitySchema = CollectionSchema(
  name: r'RewardCatalogItemOwnershipEntity',
  id: 1382654902236454533,
  properties: {
    r'acquiredAt': PropertySchema(
      id: 0,
      name: r'acquiredAt',
      type: IsarType.dateTime,
    ),
    r'catalogItemId': PropertySchema(
      id: 1,
      name: r'catalogItemId',
      type: IsarType.string,
    ),
    r'itemName': PropertySchema(
      id: 2,
      name: r'itemName',
      type: IsarType.string,
    ),
    r'price': PropertySchema(
      id: 3,
      name: r'price',
      type: IsarType.long,
    ),
    r'purchaseTransactionId': PropertySchema(
      id: 4,
      name: r'purchaseTransactionId',
      type: IsarType.string,
    )
  },
  estimateSize: _rewardCatalogItemOwnershipEntityEstimateSize,
  serialize: _rewardCatalogItemOwnershipEntitySerialize,
  deserialize: _rewardCatalogItemOwnershipEntityDeserialize,
  deserializeProp: _rewardCatalogItemOwnershipEntityDeserializeProp,
  idName: r'id',
  indexes: {
    r'catalogItemId': IndexSchema(
      id: 2094992598828618447,
      name: r'catalogItemId',
      unique: true,
      replace: true,
      properties: [
        IndexPropertySchema(
          name: r'catalogItemId',
          type: IndexType.hash,
          caseSensitive: true,
        )
      ],
    )
  },
  links: {},
  embeddedSchemas: {},
  getId: _rewardCatalogItemOwnershipEntityGetId,
  getLinks: _rewardCatalogItemOwnershipEntityGetLinks,
  attach: _rewardCatalogItemOwnershipEntityAttach,
  version: '3.4.1',
);

int _rewardCatalogItemOwnershipEntityEstimateSize(
  RewardCatalogItemOwnershipEntity object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  bytesCount += 3 + object.catalogItemId.length * 3;
  bytesCount += 3 + object.itemName.length * 3;
  bytesCount += 3 + object.purchaseTransactionId.length * 3;
  return bytesCount;
}

void _rewardCatalogItemOwnershipEntitySerialize(
  RewardCatalogItemOwnershipEntity object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeDateTime(offsets[0], object.acquiredAt);
  writer.writeString(offsets[1], object.catalogItemId);
  writer.writeString(offsets[2], object.itemName);
  writer.writeLong(offsets[3], object.price);
  writer.writeString(offsets[4], object.purchaseTransactionId);
}

RewardCatalogItemOwnershipEntity _rewardCatalogItemOwnershipEntityDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = RewardCatalogItemOwnershipEntity();
  object.acquiredAt = reader.readDateTime(offsets[0]);
  object.catalogItemId = reader.readString(offsets[1]);
  object.id = id;
  object.itemName = reader.readString(offsets[2]);
  object.price = reader.readLong(offsets[3]);
  object.purchaseTransactionId = reader.readString(offsets[4]);
  return object;
}

P _rewardCatalogItemOwnershipEntityDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readDateTime(offset)) as P;
    case 1:
      return (reader.readString(offset)) as P;
    case 2:
      return (reader.readString(offset)) as P;
    case 3:
      return (reader.readLong(offset)) as P;
    case 4:
      return (reader.readString(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

Id _rewardCatalogItemOwnershipEntityGetId(
    RewardCatalogItemOwnershipEntity object) {
  return object.id;
}

List<IsarLinkBase<dynamic>> _rewardCatalogItemOwnershipEntityGetLinks(
    RewardCatalogItemOwnershipEntity object) {
  return [];
}

void _rewardCatalogItemOwnershipEntityAttach(IsarCollection<dynamic> col, Id id,
    RewardCatalogItemOwnershipEntity object) {
  object.id = id;
}

extension RewardCatalogItemOwnershipEntityByIndex
    on IsarCollection<RewardCatalogItemOwnershipEntity> {
  Future<RewardCatalogItemOwnershipEntity?> getByCatalogItemId(
      String catalogItemId) {
    return getByIndex(r'catalogItemId', [catalogItemId]);
  }

  RewardCatalogItemOwnershipEntity? getByCatalogItemIdSync(
      String catalogItemId) {
    return getByIndexSync(r'catalogItemId', [catalogItemId]);
  }

  Future<bool> deleteByCatalogItemId(String catalogItemId) {
    return deleteByIndex(r'catalogItemId', [catalogItemId]);
  }

  bool deleteByCatalogItemIdSync(String catalogItemId) {
    return deleteByIndexSync(r'catalogItemId', [catalogItemId]);
  }

  Future<List<RewardCatalogItemOwnershipEntity?>> getAllByCatalogItemId(
      List<String> catalogItemIdValues) {
    final values = catalogItemIdValues.map((e) => [e]).toList();
    return getAllByIndex(r'catalogItemId', values);
  }

  List<RewardCatalogItemOwnershipEntity?> getAllByCatalogItemIdSync(
      List<String> catalogItemIdValues) {
    final values = catalogItemIdValues.map((e) => [e]).toList();
    return getAllByIndexSync(r'catalogItemId', values);
  }

  Future<int> deleteAllByCatalogItemId(List<String> catalogItemIdValues) {
    final values = catalogItemIdValues.map((e) => [e]).toList();
    return deleteAllByIndex(r'catalogItemId', values);
  }

  int deleteAllByCatalogItemIdSync(List<String> catalogItemIdValues) {
    final values = catalogItemIdValues.map((e) => [e]).toList();
    return deleteAllByIndexSync(r'catalogItemId', values);
  }

  Future<Id> putByCatalogItemId(RewardCatalogItemOwnershipEntity object) {
    return putByIndex(r'catalogItemId', object);
  }

  Id putByCatalogItemIdSync(RewardCatalogItemOwnershipEntity object,
      {bool saveLinks = true}) {
    return putByIndexSync(r'catalogItemId', object, saveLinks: saveLinks);
  }

  Future<List<Id>> putAllByCatalogItemId(
      List<RewardCatalogItemOwnershipEntity> objects) {
    return putAllByIndex(r'catalogItemId', objects);
  }

  List<Id> putAllByCatalogItemIdSync(
      List<RewardCatalogItemOwnershipEntity> objects,
      {bool saveLinks = true}) {
    return putAllByIndexSync(r'catalogItemId', objects, saveLinks: saveLinks);
  }
}

extension RewardCatalogItemOwnershipEntityQueryWhereSort on QueryBuilder<
    RewardCatalogItemOwnershipEntity,
    RewardCatalogItemOwnershipEntity,
    QWhere> {
  QueryBuilder<RewardCatalogItemOwnershipEntity,
      RewardCatalogItemOwnershipEntity, QAfterWhere> anyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }
}

extension RewardCatalogItemOwnershipEntityQueryWhere on QueryBuilder<
    RewardCatalogItemOwnershipEntity,
    RewardCatalogItemOwnershipEntity,
    QWhereClause> {
  QueryBuilder<RewardCatalogItemOwnershipEntity,
      RewardCatalogItemOwnershipEntity, QAfterWhereClause> idEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: id,
        upper: id,
      ));
    });
  }

  QueryBuilder<RewardCatalogItemOwnershipEntity,
      RewardCatalogItemOwnershipEntity, QAfterWhereClause> idNotEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(
              IdWhereClause.lessThan(upper: id, includeUpper: false),
            )
            .addWhereClause(
              IdWhereClause.greaterThan(lower: id, includeLower: false),
            );
      } else {
        return query
            .addWhereClause(
              IdWhereClause.greaterThan(lower: id, includeLower: false),
            )
            .addWhereClause(
              IdWhereClause.lessThan(upper: id, includeUpper: false),
            );
      }
    });
  }

  QueryBuilder<
      RewardCatalogItemOwnershipEntity,
      RewardCatalogItemOwnershipEntity,
      QAfterWhereClause> idGreaterThan(Id id, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: id, includeLower: include),
      );
    });
  }

  QueryBuilder<
      RewardCatalogItemOwnershipEntity,
      RewardCatalogItemOwnershipEntity,
      QAfterWhereClause> idLessThan(Id id, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: id, includeUpper: include),
      );
    });
  }

  QueryBuilder<RewardCatalogItemOwnershipEntity,
      RewardCatalogItemOwnershipEntity, QAfterWhereClause> idBetween(
    Id lowerId,
    Id upperId, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: lowerId,
        includeLower: includeLower,
        upper: upperId,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<
      RewardCatalogItemOwnershipEntity,
      RewardCatalogItemOwnershipEntity,
      QAfterWhereClause> catalogItemIdEqualTo(String catalogItemId) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.equalTo(
        indexName: r'catalogItemId',
        value: [catalogItemId],
      ));
    });
  }

  QueryBuilder<
      RewardCatalogItemOwnershipEntity,
      RewardCatalogItemOwnershipEntity,
      QAfterWhereClause> catalogItemIdNotEqualTo(String catalogItemId) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'catalogItemId',
              lower: [],
              upper: [catalogItemId],
              includeUpper: false,
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'catalogItemId',
              lower: [catalogItemId],
              includeLower: false,
              upper: [],
            ));
      } else {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'catalogItemId',
              lower: [catalogItemId],
              includeLower: false,
              upper: [],
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'catalogItemId',
              lower: [],
              upper: [catalogItemId],
              includeUpper: false,
            ));
      }
    });
  }
}

extension RewardCatalogItemOwnershipEntityQueryFilter on QueryBuilder<
    RewardCatalogItemOwnershipEntity,
    RewardCatalogItemOwnershipEntity,
    QFilterCondition> {
  QueryBuilder<
      RewardCatalogItemOwnershipEntity,
      RewardCatalogItemOwnershipEntity,
      QAfterFilterCondition> acquiredAtEqualTo(DateTime value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'acquiredAt',
        value: value,
      ));
    });
  }

  QueryBuilder<
      RewardCatalogItemOwnershipEntity,
      RewardCatalogItemOwnershipEntity,
      QAfterFilterCondition> acquiredAtGreaterThan(
    DateTime value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'acquiredAt',
        value: value,
      ));
    });
  }

  QueryBuilder<
      RewardCatalogItemOwnershipEntity,
      RewardCatalogItemOwnershipEntity,
      QAfterFilterCondition> acquiredAtLessThan(
    DateTime value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'acquiredAt',
        value: value,
      ));
    });
  }

  QueryBuilder<
      RewardCatalogItemOwnershipEntity,
      RewardCatalogItemOwnershipEntity,
      QAfterFilterCondition> acquiredAtBetween(
    DateTime lower,
    DateTime upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'acquiredAt',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<
      RewardCatalogItemOwnershipEntity,
      RewardCatalogItemOwnershipEntity,
      QAfterFilterCondition> catalogItemIdEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'catalogItemId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<
      RewardCatalogItemOwnershipEntity,
      RewardCatalogItemOwnershipEntity,
      QAfterFilterCondition> catalogItemIdGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'catalogItemId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<
      RewardCatalogItemOwnershipEntity,
      RewardCatalogItemOwnershipEntity,
      QAfterFilterCondition> catalogItemIdLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'catalogItemId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<
      RewardCatalogItemOwnershipEntity,
      RewardCatalogItemOwnershipEntity,
      QAfterFilterCondition> catalogItemIdBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'catalogItemId',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<
      RewardCatalogItemOwnershipEntity,
      RewardCatalogItemOwnershipEntity,
      QAfterFilterCondition> catalogItemIdStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'catalogItemId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<
      RewardCatalogItemOwnershipEntity,
      RewardCatalogItemOwnershipEntity,
      QAfterFilterCondition> catalogItemIdEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'catalogItemId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RewardCatalogItemOwnershipEntity,
          RewardCatalogItemOwnershipEntity, QAfterFilterCondition>
      catalogItemIdContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'catalogItemId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RewardCatalogItemOwnershipEntity,
          RewardCatalogItemOwnershipEntity, QAfterFilterCondition>
      catalogItemIdMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'catalogItemId',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<
      RewardCatalogItemOwnershipEntity,
      RewardCatalogItemOwnershipEntity,
      QAfterFilterCondition> catalogItemIdIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'catalogItemId',
        value: '',
      ));
    });
  }

  QueryBuilder<
      RewardCatalogItemOwnershipEntity,
      RewardCatalogItemOwnershipEntity,
      QAfterFilterCondition> catalogItemIdIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'catalogItemId',
        value: '',
      ));
    });
  }

  QueryBuilder<
      RewardCatalogItemOwnershipEntity,
      RewardCatalogItemOwnershipEntity,
      QAfterFilterCondition> idEqualTo(Id value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<RewardCatalogItemOwnershipEntity,
      RewardCatalogItemOwnershipEntity, QAfterFilterCondition> idGreaterThan(
    Id value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<RewardCatalogItemOwnershipEntity,
      RewardCatalogItemOwnershipEntity, QAfterFilterCondition> idLessThan(
    Id value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<RewardCatalogItemOwnershipEntity,
      RewardCatalogItemOwnershipEntity, QAfterFilterCondition> idBetween(
    Id lower,
    Id upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'id',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<RewardCatalogItemOwnershipEntity,
      RewardCatalogItemOwnershipEntity, QAfterFilterCondition> itemNameEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'itemName',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<
      RewardCatalogItemOwnershipEntity,
      RewardCatalogItemOwnershipEntity,
      QAfterFilterCondition> itemNameGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'itemName',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RewardCatalogItemOwnershipEntity,
      RewardCatalogItemOwnershipEntity, QAfterFilterCondition> itemNameLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'itemName',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RewardCatalogItemOwnershipEntity,
      RewardCatalogItemOwnershipEntity, QAfterFilterCondition> itemNameBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'itemName',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<
      RewardCatalogItemOwnershipEntity,
      RewardCatalogItemOwnershipEntity,
      QAfterFilterCondition> itemNameStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'itemName',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RewardCatalogItemOwnershipEntity,
      RewardCatalogItemOwnershipEntity, QAfterFilterCondition> itemNameEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'itemName',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RewardCatalogItemOwnershipEntity,
          RewardCatalogItemOwnershipEntity, QAfterFilterCondition>
      itemNameContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'itemName',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RewardCatalogItemOwnershipEntity,
          RewardCatalogItemOwnershipEntity, QAfterFilterCondition>
      itemNameMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'itemName',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<
      RewardCatalogItemOwnershipEntity,
      RewardCatalogItemOwnershipEntity,
      QAfterFilterCondition> itemNameIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'itemName',
        value: '',
      ));
    });
  }

  QueryBuilder<
      RewardCatalogItemOwnershipEntity,
      RewardCatalogItemOwnershipEntity,
      QAfterFilterCondition> itemNameIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'itemName',
        value: '',
      ));
    });
  }

  QueryBuilder<
      RewardCatalogItemOwnershipEntity,
      RewardCatalogItemOwnershipEntity,
      QAfterFilterCondition> priceEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'price',
        value: value,
      ));
    });
  }

  QueryBuilder<RewardCatalogItemOwnershipEntity,
      RewardCatalogItemOwnershipEntity, QAfterFilterCondition> priceGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'price',
        value: value,
      ));
    });
  }

  QueryBuilder<RewardCatalogItemOwnershipEntity,
      RewardCatalogItemOwnershipEntity, QAfterFilterCondition> priceLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'price',
        value: value,
      ));
    });
  }

  QueryBuilder<RewardCatalogItemOwnershipEntity,
      RewardCatalogItemOwnershipEntity, QAfterFilterCondition> priceBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'price',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<
      RewardCatalogItemOwnershipEntity,
      RewardCatalogItemOwnershipEntity,
      QAfterFilterCondition> purchaseTransactionIdEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'purchaseTransactionId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<
      RewardCatalogItemOwnershipEntity,
      RewardCatalogItemOwnershipEntity,
      QAfterFilterCondition> purchaseTransactionIdGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'purchaseTransactionId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<
      RewardCatalogItemOwnershipEntity,
      RewardCatalogItemOwnershipEntity,
      QAfterFilterCondition> purchaseTransactionIdLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'purchaseTransactionId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<
      RewardCatalogItemOwnershipEntity,
      RewardCatalogItemOwnershipEntity,
      QAfterFilterCondition> purchaseTransactionIdBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'purchaseTransactionId',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<
      RewardCatalogItemOwnershipEntity,
      RewardCatalogItemOwnershipEntity,
      QAfterFilterCondition> purchaseTransactionIdStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'purchaseTransactionId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<
      RewardCatalogItemOwnershipEntity,
      RewardCatalogItemOwnershipEntity,
      QAfterFilterCondition> purchaseTransactionIdEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'purchaseTransactionId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RewardCatalogItemOwnershipEntity,
          RewardCatalogItemOwnershipEntity, QAfterFilterCondition>
      purchaseTransactionIdContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'purchaseTransactionId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RewardCatalogItemOwnershipEntity,
          RewardCatalogItemOwnershipEntity, QAfterFilterCondition>
      purchaseTransactionIdMatches(String pattern,
          {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'purchaseTransactionId',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<
      RewardCatalogItemOwnershipEntity,
      RewardCatalogItemOwnershipEntity,
      QAfterFilterCondition> purchaseTransactionIdIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'purchaseTransactionId',
        value: '',
      ));
    });
  }

  QueryBuilder<
      RewardCatalogItemOwnershipEntity,
      RewardCatalogItemOwnershipEntity,
      QAfterFilterCondition> purchaseTransactionIdIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'purchaseTransactionId',
        value: '',
      ));
    });
  }
}

extension RewardCatalogItemOwnershipEntityQueryObject on QueryBuilder<
    RewardCatalogItemOwnershipEntity,
    RewardCatalogItemOwnershipEntity,
    QFilterCondition> {}

extension RewardCatalogItemOwnershipEntityQueryLinks on QueryBuilder<
    RewardCatalogItemOwnershipEntity,
    RewardCatalogItemOwnershipEntity,
    QFilterCondition> {}

extension RewardCatalogItemOwnershipEntityQuerySortBy on QueryBuilder<
    RewardCatalogItemOwnershipEntity,
    RewardCatalogItemOwnershipEntity,
    QSortBy> {
  QueryBuilder<RewardCatalogItemOwnershipEntity,
      RewardCatalogItemOwnershipEntity, QAfterSortBy> sortByAcquiredAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'acquiredAt', Sort.asc);
    });
  }

  QueryBuilder<RewardCatalogItemOwnershipEntity,
      RewardCatalogItemOwnershipEntity, QAfterSortBy> sortByAcquiredAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'acquiredAt', Sort.desc);
    });
  }

  QueryBuilder<RewardCatalogItemOwnershipEntity,
      RewardCatalogItemOwnershipEntity, QAfterSortBy> sortByCatalogItemId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'catalogItemId', Sort.asc);
    });
  }

  QueryBuilder<
      RewardCatalogItemOwnershipEntity,
      RewardCatalogItemOwnershipEntity,
      QAfterSortBy> sortByCatalogItemIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'catalogItemId', Sort.desc);
    });
  }

  QueryBuilder<RewardCatalogItemOwnershipEntity,
      RewardCatalogItemOwnershipEntity, QAfterSortBy> sortByItemName() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'itemName', Sort.asc);
    });
  }

  QueryBuilder<RewardCatalogItemOwnershipEntity,
      RewardCatalogItemOwnershipEntity, QAfterSortBy> sortByItemNameDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'itemName', Sort.desc);
    });
  }

  QueryBuilder<RewardCatalogItemOwnershipEntity,
      RewardCatalogItemOwnershipEntity, QAfterSortBy> sortByPrice() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'price', Sort.asc);
    });
  }

  QueryBuilder<RewardCatalogItemOwnershipEntity,
      RewardCatalogItemOwnershipEntity, QAfterSortBy> sortByPriceDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'price', Sort.desc);
    });
  }

  QueryBuilder<
      RewardCatalogItemOwnershipEntity,
      RewardCatalogItemOwnershipEntity,
      QAfterSortBy> sortByPurchaseTransactionId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'purchaseTransactionId', Sort.asc);
    });
  }

  QueryBuilder<
      RewardCatalogItemOwnershipEntity,
      RewardCatalogItemOwnershipEntity,
      QAfterSortBy> sortByPurchaseTransactionIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'purchaseTransactionId', Sort.desc);
    });
  }
}

extension RewardCatalogItemOwnershipEntityQuerySortThenBy on QueryBuilder<
    RewardCatalogItemOwnershipEntity,
    RewardCatalogItemOwnershipEntity,
    QSortThenBy> {
  QueryBuilder<RewardCatalogItemOwnershipEntity,
      RewardCatalogItemOwnershipEntity, QAfterSortBy> thenByAcquiredAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'acquiredAt', Sort.asc);
    });
  }

  QueryBuilder<RewardCatalogItemOwnershipEntity,
      RewardCatalogItemOwnershipEntity, QAfterSortBy> thenByAcquiredAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'acquiredAt', Sort.desc);
    });
  }

  QueryBuilder<RewardCatalogItemOwnershipEntity,
      RewardCatalogItemOwnershipEntity, QAfterSortBy> thenByCatalogItemId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'catalogItemId', Sort.asc);
    });
  }

  QueryBuilder<
      RewardCatalogItemOwnershipEntity,
      RewardCatalogItemOwnershipEntity,
      QAfterSortBy> thenByCatalogItemIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'catalogItemId', Sort.desc);
    });
  }

  QueryBuilder<RewardCatalogItemOwnershipEntity,
      RewardCatalogItemOwnershipEntity, QAfterSortBy> thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<RewardCatalogItemOwnershipEntity,
      RewardCatalogItemOwnershipEntity, QAfterSortBy> thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<RewardCatalogItemOwnershipEntity,
      RewardCatalogItemOwnershipEntity, QAfterSortBy> thenByItemName() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'itemName', Sort.asc);
    });
  }

  QueryBuilder<RewardCatalogItemOwnershipEntity,
      RewardCatalogItemOwnershipEntity, QAfterSortBy> thenByItemNameDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'itemName', Sort.desc);
    });
  }

  QueryBuilder<RewardCatalogItemOwnershipEntity,
      RewardCatalogItemOwnershipEntity, QAfterSortBy> thenByPrice() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'price', Sort.asc);
    });
  }

  QueryBuilder<RewardCatalogItemOwnershipEntity,
      RewardCatalogItemOwnershipEntity, QAfterSortBy> thenByPriceDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'price', Sort.desc);
    });
  }

  QueryBuilder<
      RewardCatalogItemOwnershipEntity,
      RewardCatalogItemOwnershipEntity,
      QAfterSortBy> thenByPurchaseTransactionId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'purchaseTransactionId', Sort.asc);
    });
  }

  QueryBuilder<
      RewardCatalogItemOwnershipEntity,
      RewardCatalogItemOwnershipEntity,
      QAfterSortBy> thenByPurchaseTransactionIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'purchaseTransactionId', Sort.desc);
    });
  }
}

extension RewardCatalogItemOwnershipEntityQueryWhereDistinct on QueryBuilder<
    RewardCatalogItemOwnershipEntity,
    RewardCatalogItemOwnershipEntity,
    QDistinct> {
  QueryBuilder<RewardCatalogItemOwnershipEntity,
      RewardCatalogItemOwnershipEntity, QDistinct> distinctByAcquiredAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'acquiredAt');
    });
  }

  QueryBuilder<
      RewardCatalogItemOwnershipEntity,
      RewardCatalogItemOwnershipEntity,
      QDistinct> distinctByCatalogItemId({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'catalogItemId',
          caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<
      RewardCatalogItemOwnershipEntity,
      RewardCatalogItemOwnershipEntity,
      QDistinct> distinctByItemName({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'itemName', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<RewardCatalogItemOwnershipEntity,
      RewardCatalogItemOwnershipEntity, QDistinct> distinctByPrice() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'price');
    });
  }

  QueryBuilder<
      RewardCatalogItemOwnershipEntity,
      RewardCatalogItemOwnershipEntity,
      QDistinct> distinctByPurchaseTransactionId({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'purchaseTransactionId',
          caseSensitive: caseSensitive);
    });
  }
}

extension RewardCatalogItemOwnershipEntityQueryProperty on QueryBuilder<
    RewardCatalogItemOwnershipEntity,
    RewardCatalogItemOwnershipEntity,
    QQueryProperty> {
  QueryBuilder<RewardCatalogItemOwnershipEntity, int, QQueryOperations>
      idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<RewardCatalogItemOwnershipEntity, DateTime, QQueryOperations>
      acquiredAtProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'acquiredAt');
    });
  }

  QueryBuilder<RewardCatalogItemOwnershipEntity, String, QQueryOperations>
      catalogItemIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'catalogItemId');
    });
  }

  QueryBuilder<RewardCatalogItemOwnershipEntity, String, QQueryOperations>
      itemNameProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'itemName');
    });
  }

  QueryBuilder<RewardCatalogItemOwnershipEntity, int, QQueryOperations>
      priceProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'price');
    });
  }

  QueryBuilder<RewardCatalogItemOwnershipEntity, String, QQueryOperations>
      purchaseTransactionIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'purchaseTransactionId');
    });
  }
}

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

extension GetHeartWeightEntityCollection on Isar {
  IsarCollection<HeartWeightEntity> get heartWeightEntitys => this.collection();
}

const HeartWeightEntitySchema = CollectionSchema(
  name: r'HeartWeightEntity',
  id: -6470965020287658286,
  properties: {
    r'createdAt': PropertySchema(
      id: 0,
      name: r'createdAt',
      type: IsarType.dateTime,
    ),
    r'localDate': PropertySchema(
      id: 1,
      name: r'localDate',
      type: IsarType.string,
    )
  },
  estimateSize: _heartWeightEntityEstimateSize,
  serialize: _heartWeightEntitySerialize,
  deserialize: _heartWeightEntityDeserialize,
  deserializeProp: _heartWeightEntityDeserializeProp,
  idName: r'id',
  indexes: {
    r'localDate': IndexSchema(
      id: 2744483300516138583,
      name: r'localDate',
      unique: true,
      replace: true,
      properties: [
        IndexPropertySchema(
          name: r'localDate',
          type: IndexType.hash,
          caseSensitive: true,
        )
      ],
    )
  },
  links: {},
  embeddedSchemas: {},
  getId: _heartWeightEntityGetId,
  getLinks: _heartWeightEntityGetLinks,
  attach: _heartWeightEntityAttach,
  version: '3.4.1',
);

int _heartWeightEntityEstimateSize(
  HeartWeightEntity object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  bytesCount += 3 + object.localDate.length * 3;
  return bytesCount;
}

void _heartWeightEntitySerialize(
  HeartWeightEntity object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeDateTime(offsets[0], object.createdAt);
  writer.writeString(offsets[1], object.localDate);
}

HeartWeightEntity _heartWeightEntityDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = HeartWeightEntity();
  object.createdAt = reader.readDateTime(offsets[0]);
  object.id = id;
  object.localDate = reader.readString(offsets[1]);
  return object;
}

P _heartWeightEntityDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readDateTime(offset)) as P;
    case 1:
      return (reader.readString(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

Id _heartWeightEntityGetId(HeartWeightEntity object) {
  return object.id;
}

List<IsarLinkBase<dynamic>> _heartWeightEntityGetLinks(
    HeartWeightEntity object) {
  return [];
}

void _heartWeightEntityAttach(
    IsarCollection<dynamic> col, Id id, HeartWeightEntity object) {
  object.id = id;
}

extension HeartWeightEntityByIndex on IsarCollection<HeartWeightEntity> {
  Future<HeartWeightEntity?> getByLocalDate(String localDate) {
    return getByIndex(r'localDate', [localDate]);
  }

  HeartWeightEntity? getByLocalDateSync(String localDate) {
    return getByIndexSync(r'localDate', [localDate]);
  }

  Future<bool> deleteByLocalDate(String localDate) {
    return deleteByIndex(r'localDate', [localDate]);
  }

  bool deleteByLocalDateSync(String localDate) {
    return deleteByIndexSync(r'localDate', [localDate]);
  }

  Future<List<HeartWeightEntity?>> getAllByLocalDate(
      List<String> localDateValues) {
    final values = localDateValues.map((e) => [e]).toList();
    return getAllByIndex(r'localDate', values);
  }

  List<HeartWeightEntity?> getAllByLocalDateSync(List<String> localDateValues) {
    final values = localDateValues.map((e) => [e]).toList();
    return getAllByIndexSync(r'localDate', values);
  }

  Future<int> deleteAllByLocalDate(List<String> localDateValues) {
    final values = localDateValues.map((e) => [e]).toList();
    return deleteAllByIndex(r'localDate', values);
  }

  int deleteAllByLocalDateSync(List<String> localDateValues) {
    final values = localDateValues.map((e) => [e]).toList();
    return deleteAllByIndexSync(r'localDate', values);
  }

  Future<Id> putByLocalDate(HeartWeightEntity object) {
    return putByIndex(r'localDate', object);
  }

  Id putByLocalDateSync(HeartWeightEntity object, {bool saveLinks = true}) {
    return putByIndexSync(r'localDate', object, saveLinks: saveLinks);
  }

  Future<List<Id>> putAllByLocalDate(List<HeartWeightEntity> objects) {
    return putAllByIndex(r'localDate', objects);
  }

  List<Id> putAllByLocalDateSync(List<HeartWeightEntity> objects,
      {bool saveLinks = true}) {
    return putAllByIndexSync(r'localDate', objects, saveLinks: saveLinks);
  }
}

extension HeartWeightEntityQueryWhereSort
    on QueryBuilder<HeartWeightEntity, HeartWeightEntity, QWhere> {
  QueryBuilder<HeartWeightEntity, HeartWeightEntity, QAfterWhere> anyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }
}

extension HeartWeightEntityQueryWhere
    on QueryBuilder<HeartWeightEntity, HeartWeightEntity, QWhereClause> {
  QueryBuilder<HeartWeightEntity, HeartWeightEntity, QAfterWhereClause>
      idEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: id,
        upper: id,
      ));
    });
  }

  QueryBuilder<HeartWeightEntity, HeartWeightEntity, QAfterWhereClause>
      idNotEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(
              IdWhereClause.lessThan(upper: id, includeUpper: false),
            )
            .addWhereClause(
              IdWhereClause.greaterThan(lower: id, includeLower: false),
            );
      } else {
        return query
            .addWhereClause(
              IdWhereClause.greaterThan(lower: id, includeLower: false),
            )
            .addWhereClause(
              IdWhereClause.lessThan(upper: id, includeUpper: false),
            );
      }
    });
  }

  QueryBuilder<HeartWeightEntity, HeartWeightEntity, QAfterWhereClause>
      idGreaterThan(Id id, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: id, includeLower: include),
      );
    });
  }

  QueryBuilder<HeartWeightEntity, HeartWeightEntity, QAfterWhereClause>
      idLessThan(Id id, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: id, includeUpper: include),
      );
    });
  }

  QueryBuilder<HeartWeightEntity, HeartWeightEntity, QAfterWhereClause>
      idBetween(
    Id lowerId,
    Id upperId, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: lowerId,
        includeLower: includeLower,
        upper: upperId,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<HeartWeightEntity, HeartWeightEntity, QAfterWhereClause>
      localDateEqualTo(String localDate) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.equalTo(
        indexName: r'localDate',
        value: [localDate],
      ));
    });
  }

  QueryBuilder<HeartWeightEntity, HeartWeightEntity, QAfterWhereClause>
      localDateNotEqualTo(String localDate) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'localDate',
              lower: [],
              upper: [localDate],
              includeUpper: false,
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'localDate',
              lower: [localDate],
              includeLower: false,
              upper: [],
            ));
      } else {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'localDate',
              lower: [localDate],
              includeLower: false,
              upper: [],
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'localDate',
              lower: [],
              upper: [localDate],
              includeUpper: false,
            ));
      }
    });
  }
}

extension HeartWeightEntityQueryFilter
    on QueryBuilder<HeartWeightEntity, HeartWeightEntity, QFilterCondition> {
  QueryBuilder<HeartWeightEntity, HeartWeightEntity, QAfterFilterCondition>
      createdAtEqualTo(DateTime value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'createdAt',
        value: value,
      ));
    });
  }

  QueryBuilder<HeartWeightEntity, HeartWeightEntity, QAfterFilterCondition>
      createdAtGreaterThan(
    DateTime value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'createdAt',
        value: value,
      ));
    });
  }

  QueryBuilder<HeartWeightEntity, HeartWeightEntity, QAfterFilterCondition>
      createdAtLessThan(
    DateTime value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'createdAt',
        value: value,
      ));
    });
  }

  QueryBuilder<HeartWeightEntity, HeartWeightEntity, QAfterFilterCondition>
      createdAtBetween(
    DateTime lower,
    DateTime upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'createdAt',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<HeartWeightEntity, HeartWeightEntity, QAfterFilterCondition>
      idEqualTo(Id value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<HeartWeightEntity, HeartWeightEntity, QAfterFilterCondition>
      idGreaterThan(
    Id value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<HeartWeightEntity, HeartWeightEntity, QAfterFilterCondition>
      idLessThan(
    Id value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<HeartWeightEntity, HeartWeightEntity, QAfterFilterCondition>
      idBetween(
    Id lower,
    Id upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'id',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<HeartWeightEntity, HeartWeightEntity, QAfterFilterCondition>
      localDateEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'localDate',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<HeartWeightEntity, HeartWeightEntity, QAfterFilterCondition>
      localDateGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'localDate',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<HeartWeightEntity, HeartWeightEntity, QAfterFilterCondition>
      localDateLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'localDate',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<HeartWeightEntity, HeartWeightEntity, QAfterFilterCondition>
      localDateBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'localDate',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<HeartWeightEntity, HeartWeightEntity, QAfterFilterCondition>
      localDateStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'localDate',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<HeartWeightEntity, HeartWeightEntity, QAfterFilterCondition>
      localDateEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'localDate',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<HeartWeightEntity, HeartWeightEntity, QAfterFilterCondition>
      localDateContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'localDate',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<HeartWeightEntity, HeartWeightEntity, QAfterFilterCondition>
      localDateMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'localDate',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<HeartWeightEntity, HeartWeightEntity, QAfterFilterCondition>
      localDateIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'localDate',
        value: '',
      ));
    });
  }

  QueryBuilder<HeartWeightEntity, HeartWeightEntity, QAfterFilterCondition>
      localDateIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'localDate',
        value: '',
      ));
    });
  }
}

extension HeartWeightEntityQueryObject
    on QueryBuilder<HeartWeightEntity, HeartWeightEntity, QFilterCondition> {}

extension HeartWeightEntityQueryLinks
    on QueryBuilder<HeartWeightEntity, HeartWeightEntity, QFilterCondition> {}

extension HeartWeightEntityQuerySortBy
    on QueryBuilder<HeartWeightEntity, HeartWeightEntity, QSortBy> {
  QueryBuilder<HeartWeightEntity, HeartWeightEntity, QAfterSortBy>
      sortByCreatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdAt', Sort.asc);
    });
  }

  QueryBuilder<HeartWeightEntity, HeartWeightEntity, QAfterSortBy>
      sortByCreatedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdAt', Sort.desc);
    });
  }

  QueryBuilder<HeartWeightEntity, HeartWeightEntity, QAfterSortBy>
      sortByLocalDate() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'localDate', Sort.asc);
    });
  }

  QueryBuilder<HeartWeightEntity, HeartWeightEntity, QAfterSortBy>
      sortByLocalDateDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'localDate', Sort.desc);
    });
  }
}

extension HeartWeightEntityQuerySortThenBy
    on QueryBuilder<HeartWeightEntity, HeartWeightEntity, QSortThenBy> {
  QueryBuilder<HeartWeightEntity, HeartWeightEntity, QAfterSortBy>
      thenByCreatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdAt', Sort.asc);
    });
  }

  QueryBuilder<HeartWeightEntity, HeartWeightEntity, QAfterSortBy>
      thenByCreatedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdAt', Sort.desc);
    });
  }

  QueryBuilder<HeartWeightEntity, HeartWeightEntity, QAfterSortBy> thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<HeartWeightEntity, HeartWeightEntity, QAfterSortBy>
      thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<HeartWeightEntity, HeartWeightEntity, QAfterSortBy>
      thenByLocalDate() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'localDate', Sort.asc);
    });
  }

  QueryBuilder<HeartWeightEntity, HeartWeightEntity, QAfterSortBy>
      thenByLocalDateDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'localDate', Sort.desc);
    });
  }
}

extension HeartWeightEntityQueryWhereDistinct
    on QueryBuilder<HeartWeightEntity, HeartWeightEntity, QDistinct> {
  QueryBuilder<HeartWeightEntity, HeartWeightEntity, QDistinct>
      distinctByCreatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'createdAt');
    });
  }

  QueryBuilder<HeartWeightEntity, HeartWeightEntity, QDistinct>
      distinctByLocalDate({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'localDate', caseSensitive: caseSensitive);
    });
  }
}

extension HeartWeightEntityQueryProperty
    on QueryBuilder<HeartWeightEntity, HeartWeightEntity, QQueryProperty> {
  QueryBuilder<HeartWeightEntity, int, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<HeartWeightEntity, DateTime, QQueryOperations>
      createdAtProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'createdAt');
    });
  }

  QueryBuilder<HeartWeightEntity, String, QQueryOperations>
      localDateProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'localDate');
    });
  }
}

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

extension GetAnubisJudgmentEntityCollection on Isar {
  IsarCollection<AnubisJudgmentEntity> get anubisJudgmentEntitys =>
      this.collection();
}

const AnubisJudgmentEntitySchema = CollectionSchema(
  name: r'AnubisJudgmentEntity',
  id: -7211020009086859188,
  properties: {
    r'canonicalTriggerDateSet': PropertySchema(
      id: 0,
      name: r'canonicalTriggerDateSet',
      type: IsarType.string,
    ),
    r'issuedAt': PropertySchema(
      id: 1,
      name: r'issuedAt',
      type: IsarType.dateTime,
    ),
    r'triggerDatesJson': PropertySchema(
      id: 2,
      name: r'triggerDatesJson',
      type: IsarType.string,
    )
  },
  estimateSize: _anubisJudgmentEntityEstimateSize,
  serialize: _anubisJudgmentEntitySerialize,
  deserialize: _anubisJudgmentEntityDeserialize,
  deserializeProp: _anubisJudgmentEntityDeserializeProp,
  idName: r'id',
  indexes: {
    r'canonicalTriggerDateSet': IndexSchema(
      id: 2540682272481593029,
      name: r'canonicalTriggerDateSet',
      unique: true,
      replace: true,
      properties: [
        IndexPropertySchema(
          name: r'canonicalTriggerDateSet',
          type: IndexType.hash,
          caseSensitive: true,
        )
      ],
    )
  },
  links: {},
  embeddedSchemas: {},
  getId: _anubisJudgmentEntityGetId,
  getLinks: _anubisJudgmentEntityGetLinks,
  attach: _anubisJudgmentEntityAttach,
  version: '3.4.1',
);

int _anubisJudgmentEntityEstimateSize(
  AnubisJudgmentEntity object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  bytesCount += 3 + object.canonicalTriggerDateSet.length * 3;
  bytesCount += 3 + object.triggerDatesJson.length * 3;
  return bytesCount;
}

void _anubisJudgmentEntitySerialize(
  AnubisJudgmentEntity object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeString(offsets[0], object.canonicalTriggerDateSet);
  writer.writeDateTime(offsets[1], object.issuedAt);
  writer.writeString(offsets[2], object.triggerDatesJson);
}

AnubisJudgmentEntity _anubisJudgmentEntityDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = AnubisJudgmentEntity();
  object.canonicalTriggerDateSet = reader.readString(offsets[0]);
  object.id = id;
  object.issuedAt = reader.readDateTime(offsets[1]);
  object.triggerDatesJson = reader.readString(offsets[2]);
  return object;
}

P _anubisJudgmentEntityDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readString(offset)) as P;
    case 1:
      return (reader.readDateTime(offset)) as P;
    case 2:
      return (reader.readString(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

Id _anubisJudgmentEntityGetId(AnubisJudgmentEntity object) {
  return object.id;
}

List<IsarLinkBase<dynamic>> _anubisJudgmentEntityGetLinks(
    AnubisJudgmentEntity object) {
  return [];
}

void _anubisJudgmentEntityAttach(
    IsarCollection<dynamic> col, Id id, AnubisJudgmentEntity object) {
  object.id = id;
}

extension AnubisJudgmentEntityByIndex on IsarCollection<AnubisJudgmentEntity> {
  Future<AnubisJudgmentEntity?> getByCanonicalTriggerDateSet(
      String canonicalTriggerDateSet) {
    return getByIndex(r'canonicalTriggerDateSet', [canonicalTriggerDateSet]);
  }

  AnubisJudgmentEntity? getByCanonicalTriggerDateSetSync(
      String canonicalTriggerDateSet) {
    return getByIndexSync(
        r'canonicalTriggerDateSet', [canonicalTriggerDateSet]);
  }

  Future<bool> deleteByCanonicalTriggerDateSet(String canonicalTriggerDateSet) {
    return deleteByIndex(r'canonicalTriggerDateSet', [canonicalTriggerDateSet]);
  }

  bool deleteByCanonicalTriggerDateSetSync(String canonicalTriggerDateSet) {
    return deleteByIndexSync(
        r'canonicalTriggerDateSet', [canonicalTriggerDateSet]);
  }

  Future<List<AnubisJudgmentEntity?>> getAllByCanonicalTriggerDateSet(
      List<String> canonicalTriggerDateSetValues) {
    final values = canonicalTriggerDateSetValues.map((e) => [e]).toList();
    return getAllByIndex(r'canonicalTriggerDateSet', values);
  }

  List<AnubisJudgmentEntity?> getAllByCanonicalTriggerDateSetSync(
      List<String> canonicalTriggerDateSetValues) {
    final values = canonicalTriggerDateSetValues.map((e) => [e]).toList();
    return getAllByIndexSync(r'canonicalTriggerDateSet', values);
  }

  Future<int> deleteAllByCanonicalTriggerDateSet(
      List<String> canonicalTriggerDateSetValues) {
    final values = canonicalTriggerDateSetValues.map((e) => [e]).toList();
    return deleteAllByIndex(r'canonicalTriggerDateSet', values);
  }

  int deleteAllByCanonicalTriggerDateSetSync(
      List<String> canonicalTriggerDateSetValues) {
    final values = canonicalTriggerDateSetValues.map((e) => [e]).toList();
    return deleteAllByIndexSync(r'canonicalTriggerDateSet', values);
  }

  Future<Id> putByCanonicalTriggerDateSet(AnubisJudgmentEntity object) {
    return putByIndex(r'canonicalTriggerDateSet', object);
  }

  Id putByCanonicalTriggerDateSetSync(AnubisJudgmentEntity object,
      {bool saveLinks = true}) {
    return putByIndexSync(r'canonicalTriggerDateSet', object,
        saveLinks: saveLinks);
  }

  Future<List<Id>> putAllByCanonicalTriggerDateSet(
      List<AnubisJudgmentEntity> objects) {
    return putAllByIndex(r'canonicalTriggerDateSet', objects);
  }

  List<Id> putAllByCanonicalTriggerDateSetSync(
      List<AnubisJudgmentEntity> objects,
      {bool saveLinks = true}) {
    return putAllByIndexSync(r'canonicalTriggerDateSet', objects,
        saveLinks: saveLinks);
  }
}

extension AnubisJudgmentEntityQueryWhereSort
    on QueryBuilder<AnubisJudgmentEntity, AnubisJudgmentEntity, QWhere> {
  QueryBuilder<AnubisJudgmentEntity, AnubisJudgmentEntity, QAfterWhere>
      anyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }
}

extension AnubisJudgmentEntityQueryWhere
    on QueryBuilder<AnubisJudgmentEntity, AnubisJudgmentEntity, QWhereClause> {
  QueryBuilder<AnubisJudgmentEntity, AnubisJudgmentEntity, QAfterWhereClause>
      idEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: id,
        upper: id,
      ));
    });
  }

  QueryBuilder<AnubisJudgmentEntity, AnubisJudgmentEntity, QAfterWhereClause>
      idNotEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(
              IdWhereClause.lessThan(upper: id, includeUpper: false),
            )
            .addWhereClause(
              IdWhereClause.greaterThan(lower: id, includeLower: false),
            );
      } else {
        return query
            .addWhereClause(
              IdWhereClause.greaterThan(lower: id, includeLower: false),
            )
            .addWhereClause(
              IdWhereClause.lessThan(upper: id, includeUpper: false),
            );
      }
    });
  }

  QueryBuilder<AnubisJudgmentEntity, AnubisJudgmentEntity, QAfterWhereClause>
      idGreaterThan(Id id, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: id, includeLower: include),
      );
    });
  }

  QueryBuilder<AnubisJudgmentEntity, AnubisJudgmentEntity, QAfterWhereClause>
      idLessThan(Id id, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: id, includeUpper: include),
      );
    });
  }

  QueryBuilder<AnubisJudgmentEntity, AnubisJudgmentEntity, QAfterWhereClause>
      idBetween(
    Id lowerId,
    Id upperId, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: lowerId,
        includeLower: includeLower,
        upper: upperId,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<AnubisJudgmentEntity, AnubisJudgmentEntity, QAfterWhereClause>
      canonicalTriggerDateSetEqualTo(String canonicalTriggerDateSet) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.equalTo(
        indexName: r'canonicalTriggerDateSet',
        value: [canonicalTriggerDateSet],
      ));
    });
  }

  QueryBuilder<AnubisJudgmentEntity, AnubisJudgmentEntity, QAfterWhereClause>
      canonicalTriggerDateSetNotEqualTo(String canonicalTriggerDateSet) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'canonicalTriggerDateSet',
              lower: [],
              upper: [canonicalTriggerDateSet],
              includeUpper: false,
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'canonicalTriggerDateSet',
              lower: [canonicalTriggerDateSet],
              includeLower: false,
              upper: [],
            ));
      } else {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'canonicalTriggerDateSet',
              lower: [canonicalTriggerDateSet],
              includeLower: false,
              upper: [],
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'canonicalTriggerDateSet',
              lower: [],
              upper: [canonicalTriggerDateSet],
              includeUpper: false,
            ));
      }
    });
  }
}

extension AnubisJudgmentEntityQueryFilter on QueryBuilder<AnubisJudgmentEntity,
    AnubisJudgmentEntity, QFilterCondition> {
  QueryBuilder<AnubisJudgmentEntity, AnubisJudgmentEntity,
      QAfterFilterCondition> canonicalTriggerDateSetEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'canonicalTriggerDateSet',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<AnubisJudgmentEntity, AnubisJudgmentEntity,
      QAfterFilterCondition> canonicalTriggerDateSetGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'canonicalTriggerDateSet',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<AnubisJudgmentEntity, AnubisJudgmentEntity,
      QAfterFilterCondition> canonicalTriggerDateSetLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'canonicalTriggerDateSet',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<AnubisJudgmentEntity, AnubisJudgmentEntity,
      QAfterFilterCondition> canonicalTriggerDateSetBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'canonicalTriggerDateSet',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<AnubisJudgmentEntity, AnubisJudgmentEntity,
      QAfterFilterCondition> canonicalTriggerDateSetStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'canonicalTriggerDateSet',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<AnubisJudgmentEntity, AnubisJudgmentEntity,
      QAfterFilterCondition> canonicalTriggerDateSetEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'canonicalTriggerDateSet',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<AnubisJudgmentEntity, AnubisJudgmentEntity,
          QAfterFilterCondition>
      canonicalTriggerDateSetContains(String value,
          {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'canonicalTriggerDateSet',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<AnubisJudgmentEntity, AnubisJudgmentEntity,
          QAfterFilterCondition>
      canonicalTriggerDateSetMatches(String pattern,
          {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'canonicalTriggerDateSet',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<AnubisJudgmentEntity, AnubisJudgmentEntity,
      QAfterFilterCondition> canonicalTriggerDateSetIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'canonicalTriggerDateSet',
        value: '',
      ));
    });
  }

  QueryBuilder<AnubisJudgmentEntity, AnubisJudgmentEntity,
      QAfterFilterCondition> canonicalTriggerDateSetIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'canonicalTriggerDateSet',
        value: '',
      ));
    });
  }

  QueryBuilder<AnubisJudgmentEntity, AnubisJudgmentEntity,
      QAfterFilterCondition> idEqualTo(Id value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<AnubisJudgmentEntity, AnubisJudgmentEntity,
      QAfterFilterCondition> idGreaterThan(
    Id value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<AnubisJudgmentEntity, AnubisJudgmentEntity,
      QAfterFilterCondition> idLessThan(
    Id value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<AnubisJudgmentEntity, AnubisJudgmentEntity,
      QAfterFilterCondition> idBetween(
    Id lower,
    Id upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'id',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<AnubisJudgmentEntity, AnubisJudgmentEntity,
      QAfterFilterCondition> issuedAtEqualTo(DateTime value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'issuedAt',
        value: value,
      ));
    });
  }

  QueryBuilder<AnubisJudgmentEntity, AnubisJudgmentEntity,
      QAfterFilterCondition> issuedAtGreaterThan(
    DateTime value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'issuedAt',
        value: value,
      ));
    });
  }

  QueryBuilder<AnubisJudgmentEntity, AnubisJudgmentEntity,
      QAfterFilterCondition> issuedAtLessThan(
    DateTime value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'issuedAt',
        value: value,
      ));
    });
  }

  QueryBuilder<AnubisJudgmentEntity, AnubisJudgmentEntity,
      QAfterFilterCondition> issuedAtBetween(
    DateTime lower,
    DateTime upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'issuedAt',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<AnubisJudgmentEntity, AnubisJudgmentEntity,
      QAfterFilterCondition> triggerDatesJsonEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'triggerDatesJson',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<AnubisJudgmentEntity, AnubisJudgmentEntity,
      QAfterFilterCondition> triggerDatesJsonGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'triggerDatesJson',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<AnubisJudgmentEntity, AnubisJudgmentEntity,
      QAfterFilterCondition> triggerDatesJsonLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'triggerDatesJson',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<AnubisJudgmentEntity, AnubisJudgmentEntity,
      QAfterFilterCondition> triggerDatesJsonBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'triggerDatesJson',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<AnubisJudgmentEntity, AnubisJudgmentEntity,
      QAfterFilterCondition> triggerDatesJsonStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'triggerDatesJson',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<AnubisJudgmentEntity, AnubisJudgmentEntity,
      QAfterFilterCondition> triggerDatesJsonEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'triggerDatesJson',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<AnubisJudgmentEntity, AnubisJudgmentEntity,
          QAfterFilterCondition>
      triggerDatesJsonContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'triggerDatesJson',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<AnubisJudgmentEntity, AnubisJudgmentEntity,
          QAfterFilterCondition>
      triggerDatesJsonMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'triggerDatesJson',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<AnubisJudgmentEntity, AnubisJudgmentEntity,
      QAfterFilterCondition> triggerDatesJsonIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'triggerDatesJson',
        value: '',
      ));
    });
  }

  QueryBuilder<AnubisJudgmentEntity, AnubisJudgmentEntity,
      QAfterFilterCondition> triggerDatesJsonIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'triggerDatesJson',
        value: '',
      ));
    });
  }
}

extension AnubisJudgmentEntityQueryObject on QueryBuilder<AnubisJudgmentEntity,
    AnubisJudgmentEntity, QFilterCondition> {}

extension AnubisJudgmentEntityQueryLinks on QueryBuilder<AnubisJudgmentEntity,
    AnubisJudgmentEntity, QFilterCondition> {}

extension AnubisJudgmentEntityQuerySortBy
    on QueryBuilder<AnubisJudgmentEntity, AnubisJudgmentEntity, QSortBy> {
  QueryBuilder<AnubisJudgmentEntity, AnubisJudgmentEntity, QAfterSortBy>
      sortByCanonicalTriggerDateSet() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'canonicalTriggerDateSet', Sort.asc);
    });
  }

  QueryBuilder<AnubisJudgmentEntity, AnubisJudgmentEntity, QAfterSortBy>
      sortByCanonicalTriggerDateSetDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'canonicalTriggerDateSet', Sort.desc);
    });
  }

  QueryBuilder<AnubisJudgmentEntity, AnubisJudgmentEntity, QAfterSortBy>
      sortByIssuedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'issuedAt', Sort.asc);
    });
  }

  QueryBuilder<AnubisJudgmentEntity, AnubisJudgmentEntity, QAfterSortBy>
      sortByIssuedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'issuedAt', Sort.desc);
    });
  }

  QueryBuilder<AnubisJudgmentEntity, AnubisJudgmentEntity, QAfterSortBy>
      sortByTriggerDatesJson() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'triggerDatesJson', Sort.asc);
    });
  }

  QueryBuilder<AnubisJudgmentEntity, AnubisJudgmentEntity, QAfterSortBy>
      sortByTriggerDatesJsonDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'triggerDatesJson', Sort.desc);
    });
  }
}

extension AnubisJudgmentEntityQuerySortThenBy
    on QueryBuilder<AnubisJudgmentEntity, AnubisJudgmentEntity, QSortThenBy> {
  QueryBuilder<AnubisJudgmentEntity, AnubisJudgmentEntity, QAfterSortBy>
      thenByCanonicalTriggerDateSet() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'canonicalTriggerDateSet', Sort.asc);
    });
  }

  QueryBuilder<AnubisJudgmentEntity, AnubisJudgmentEntity, QAfterSortBy>
      thenByCanonicalTriggerDateSetDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'canonicalTriggerDateSet', Sort.desc);
    });
  }

  QueryBuilder<AnubisJudgmentEntity, AnubisJudgmentEntity, QAfterSortBy>
      thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<AnubisJudgmentEntity, AnubisJudgmentEntity, QAfterSortBy>
      thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<AnubisJudgmentEntity, AnubisJudgmentEntity, QAfterSortBy>
      thenByIssuedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'issuedAt', Sort.asc);
    });
  }

  QueryBuilder<AnubisJudgmentEntity, AnubisJudgmentEntity, QAfterSortBy>
      thenByIssuedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'issuedAt', Sort.desc);
    });
  }

  QueryBuilder<AnubisJudgmentEntity, AnubisJudgmentEntity, QAfterSortBy>
      thenByTriggerDatesJson() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'triggerDatesJson', Sort.asc);
    });
  }

  QueryBuilder<AnubisJudgmentEntity, AnubisJudgmentEntity, QAfterSortBy>
      thenByTriggerDatesJsonDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'triggerDatesJson', Sort.desc);
    });
  }
}

extension AnubisJudgmentEntityQueryWhereDistinct
    on QueryBuilder<AnubisJudgmentEntity, AnubisJudgmentEntity, QDistinct> {
  QueryBuilder<AnubisJudgmentEntity, AnubisJudgmentEntity, QDistinct>
      distinctByCanonicalTriggerDateSet({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'canonicalTriggerDateSet',
          caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<AnubisJudgmentEntity, AnubisJudgmentEntity, QDistinct>
      distinctByIssuedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'issuedAt');
    });
  }

  QueryBuilder<AnubisJudgmentEntity, AnubisJudgmentEntity, QDistinct>
      distinctByTriggerDatesJson({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'triggerDatesJson',
          caseSensitive: caseSensitive);
    });
  }
}

extension AnubisJudgmentEntityQueryProperty on QueryBuilder<
    AnubisJudgmentEntity, AnubisJudgmentEntity, QQueryProperty> {
  QueryBuilder<AnubisJudgmentEntity, int, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<AnubisJudgmentEntity, String, QQueryOperations>
      canonicalTriggerDateSetProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'canonicalTriggerDateSet');
    });
  }

  QueryBuilder<AnubisJudgmentEntity, DateTime, QQueryOperations>
      issuedAtProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'issuedAt');
    });
  }

  QueryBuilder<AnubisJudgmentEntity, String, QQueryOperations>
      triggerDatesJsonProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'triggerDatesJson');
    });
  }
}

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

extension GetPendingSyncEntityCollection on Isar {
  IsarCollection<PendingSyncEntity> get pendingSyncEntitys => this.collection();
}

const PendingSyncEntitySchema = CollectionSchema(
  name: r'PendingSyncEntity',
  id: -1206735066802496526,
  properties: {
    r'attemptState': PropertySchema(
      id: 0,
      name: r'attemptState',
      type: IsarType.string,
    ),
    r'createdAt': PropertySchema(
      id: 1,
      name: r'createdAt',
      type: IsarType.dateTime,
    ),
    r'deduplicationKey': PropertySchema(
      id: 2,
      name: r'deduplicationKey',
      type: IsarType.string,
    ),
    r'externalId': PropertySchema(
      id: 3,
      name: r'externalId',
      type: IsarType.string,
    ),
    r'kind': PropertySchema(
      id: 4,
      name: r'kind',
      type: IsarType.string,
    ),
    r'requestCipherText': PropertySchema(
      id: 5,
      name: r'requestCipherText',
      type: IsarType.longList,
    ),
    r'requestKeyVersion': PropertySchema(
      id: 6,
      name: r'requestKeyVersion',
      type: IsarType.long,
    ),
    r'requestMac': PropertySchema(
      id: 7,
      name: r'requestMac',
      type: IsarType.longList,
    ),
    r'requestNonce': PropertySchema(
      id: 8,
      name: r'requestNonce',
      type: IsarType.longList,
    ),
    r'uniqueKey': PropertySchema(
      id: 9,
      name: r'uniqueKey',
      type: IsarType.string,
    )
  },
  estimateSize: _pendingSyncEntityEstimateSize,
  serialize: _pendingSyncEntitySerialize,
  deserialize: _pendingSyncEntityDeserialize,
  deserializeProp: _pendingSyncEntityDeserializeProp,
  idName: r'id',
  indexes: {
    r'uniqueKey': IndexSchema(
      id: -866995956150369819,
      name: r'uniqueKey',
      unique: true,
      replace: true,
      properties: [
        IndexPropertySchema(
          name: r'uniqueKey',
          type: IndexType.hash,
          caseSensitive: true,
        )
      ],
    )
  },
  links: {},
  embeddedSchemas: {},
  getId: _pendingSyncEntityGetId,
  getLinks: _pendingSyncEntityGetLinks,
  attach: _pendingSyncEntityAttach,
  version: '3.4.1',
);

int _pendingSyncEntityEstimateSize(
  PendingSyncEntity object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  bytesCount += 3 + object.attemptState.length * 3;
  bytesCount += 3 + object.deduplicationKey.length * 3;
  bytesCount += 3 + object.externalId.length * 3;
  bytesCount += 3 + object.kind.length * 3;
  bytesCount += 3 + object.requestCipherText.length * 8;
  bytesCount += 3 + object.requestMac.length * 8;
  bytesCount += 3 + object.requestNonce.length * 8;
  bytesCount += 3 + object.uniqueKey.length * 3;
  return bytesCount;
}

void _pendingSyncEntitySerialize(
  PendingSyncEntity object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeString(offsets[0], object.attemptState);
  writer.writeDateTime(offsets[1], object.createdAt);
  writer.writeString(offsets[2], object.deduplicationKey);
  writer.writeString(offsets[3], object.externalId);
  writer.writeString(offsets[4], object.kind);
  writer.writeLongList(offsets[5], object.requestCipherText);
  writer.writeLong(offsets[6], object.requestKeyVersion);
  writer.writeLongList(offsets[7], object.requestMac);
  writer.writeLongList(offsets[8], object.requestNonce);
  writer.writeString(offsets[9], object.uniqueKey);
}

PendingSyncEntity _pendingSyncEntityDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = PendingSyncEntity();
  object.attemptState = reader.readString(offsets[0]);
  object.createdAt = reader.readDateTime(offsets[1]);
  object.deduplicationKey = reader.readString(offsets[2]);
  object.externalId = reader.readString(offsets[3]);
  object.id = id;
  object.kind = reader.readString(offsets[4]);
  object.requestCipherText = reader.readLongList(offsets[5]) ?? [];
  object.requestKeyVersion = reader.readLong(offsets[6]);
  object.requestMac = reader.readLongList(offsets[7]) ?? [];
  object.requestNonce = reader.readLongList(offsets[8]) ?? [];
  object.uniqueKey = reader.readString(offsets[9]);
  return object;
}

P _pendingSyncEntityDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readString(offset)) as P;
    case 1:
      return (reader.readDateTime(offset)) as P;
    case 2:
      return (reader.readString(offset)) as P;
    case 3:
      return (reader.readString(offset)) as P;
    case 4:
      return (reader.readString(offset)) as P;
    case 5:
      return (reader.readLongList(offset) ?? []) as P;
    case 6:
      return (reader.readLong(offset)) as P;
    case 7:
      return (reader.readLongList(offset) ?? []) as P;
    case 8:
      return (reader.readLongList(offset) ?? []) as P;
    case 9:
      return (reader.readString(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

Id _pendingSyncEntityGetId(PendingSyncEntity object) {
  return object.id;
}

List<IsarLinkBase<dynamic>> _pendingSyncEntityGetLinks(
    PendingSyncEntity object) {
  return [];
}

void _pendingSyncEntityAttach(
    IsarCollection<dynamic> col, Id id, PendingSyncEntity object) {
  object.id = id;
}

extension PendingSyncEntityByIndex on IsarCollection<PendingSyncEntity> {
  Future<PendingSyncEntity?> getByUniqueKey(String uniqueKey) {
    return getByIndex(r'uniqueKey', [uniqueKey]);
  }

  PendingSyncEntity? getByUniqueKeySync(String uniqueKey) {
    return getByIndexSync(r'uniqueKey', [uniqueKey]);
  }

  Future<bool> deleteByUniqueKey(String uniqueKey) {
    return deleteByIndex(r'uniqueKey', [uniqueKey]);
  }

  bool deleteByUniqueKeySync(String uniqueKey) {
    return deleteByIndexSync(r'uniqueKey', [uniqueKey]);
  }

  Future<List<PendingSyncEntity?>> getAllByUniqueKey(
      List<String> uniqueKeyValues) {
    final values = uniqueKeyValues.map((e) => [e]).toList();
    return getAllByIndex(r'uniqueKey', values);
  }

  List<PendingSyncEntity?> getAllByUniqueKeySync(List<String> uniqueKeyValues) {
    final values = uniqueKeyValues.map((e) => [e]).toList();
    return getAllByIndexSync(r'uniqueKey', values);
  }

  Future<int> deleteAllByUniqueKey(List<String> uniqueKeyValues) {
    final values = uniqueKeyValues.map((e) => [e]).toList();
    return deleteAllByIndex(r'uniqueKey', values);
  }

  int deleteAllByUniqueKeySync(List<String> uniqueKeyValues) {
    final values = uniqueKeyValues.map((e) => [e]).toList();
    return deleteAllByIndexSync(r'uniqueKey', values);
  }

  Future<Id> putByUniqueKey(PendingSyncEntity object) {
    return putByIndex(r'uniqueKey', object);
  }

  Id putByUniqueKeySync(PendingSyncEntity object, {bool saveLinks = true}) {
    return putByIndexSync(r'uniqueKey', object, saveLinks: saveLinks);
  }

  Future<List<Id>> putAllByUniqueKey(List<PendingSyncEntity> objects) {
    return putAllByIndex(r'uniqueKey', objects);
  }

  List<Id> putAllByUniqueKeySync(List<PendingSyncEntity> objects,
      {bool saveLinks = true}) {
    return putAllByIndexSync(r'uniqueKey', objects, saveLinks: saveLinks);
  }
}

extension PendingSyncEntityQueryWhereSort
    on QueryBuilder<PendingSyncEntity, PendingSyncEntity, QWhere> {
  QueryBuilder<PendingSyncEntity, PendingSyncEntity, QAfterWhere> anyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }
}

extension PendingSyncEntityQueryWhere
    on QueryBuilder<PendingSyncEntity, PendingSyncEntity, QWhereClause> {
  QueryBuilder<PendingSyncEntity, PendingSyncEntity, QAfterWhereClause>
      idEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: id,
        upper: id,
      ));
    });
  }

  QueryBuilder<PendingSyncEntity, PendingSyncEntity, QAfterWhereClause>
      idNotEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(
              IdWhereClause.lessThan(upper: id, includeUpper: false),
            )
            .addWhereClause(
              IdWhereClause.greaterThan(lower: id, includeLower: false),
            );
      } else {
        return query
            .addWhereClause(
              IdWhereClause.greaterThan(lower: id, includeLower: false),
            )
            .addWhereClause(
              IdWhereClause.lessThan(upper: id, includeUpper: false),
            );
      }
    });
  }

  QueryBuilder<PendingSyncEntity, PendingSyncEntity, QAfterWhereClause>
      idGreaterThan(Id id, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: id, includeLower: include),
      );
    });
  }

  QueryBuilder<PendingSyncEntity, PendingSyncEntity, QAfterWhereClause>
      idLessThan(Id id, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: id, includeUpper: include),
      );
    });
  }

  QueryBuilder<PendingSyncEntity, PendingSyncEntity, QAfterWhereClause>
      idBetween(
    Id lowerId,
    Id upperId, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: lowerId,
        includeLower: includeLower,
        upper: upperId,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<PendingSyncEntity, PendingSyncEntity, QAfterWhereClause>
      uniqueKeyEqualTo(String uniqueKey) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.equalTo(
        indexName: r'uniqueKey',
        value: [uniqueKey],
      ));
    });
  }

  QueryBuilder<PendingSyncEntity, PendingSyncEntity, QAfterWhereClause>
      uniqueKeyNotEqualTo(String uniqueKey) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'uniqueKey',
              lower: [],
              upper: [uniqueKey],
              includeUpper: false,
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'uniqueKey',
              lower: [uniqueKey],
              includeLower: false,
              upper: [],
            ));
      } else {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'uniqueKey',
              lower: [uniqueKey],
              includeLower: false,
              upper: [],
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'uniqueKey',
              lower: [],
              upper: [uniqueKey],
              includeUpper: false,
            ));
      }
    });
  }
}

extension PendingSyncEntityQueryFilter
    on QueryBuilder<PendingSyncEntity, PendingSyncEntity, QFilterCondition> {
  QueryBuilder<PendingSyncEntity, PendingSyncEntity, QAfterFilterCondition>
      attemptStateEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'attemptState',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<PendingSyncEntity, PendingSyncEntity, QAfterFilterCondition>
      attemptStateGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'attemptState',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<PendingSyncEntity, PendingSyncEntity, QAfterFilterCondition>
      attemptStateLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'attemptState',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<PendingSyncEntity, PendingSyncEntity, QAfterFilterCondition>
      attemptStateBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'attemptState',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<PendingSyncEntity, PendingSyncEntity, QAfterFilterCondition>
      attemptStateStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'attemptState',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<PendingSyncEntity, PendingSyncEntity, QAfterFilterCondition>
      attemptStateEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'attemptState',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<PendingSyncEntity, PendingSyncEntity, QAfterFilterCondition>
      attemptStateContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'attemptState',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<PendingSyncEntity, PendingSyncEntity, QAfterFilterCondition>
      attemptStateMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'attemptState',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<PendingSyncEntity, PendingSyncEntity, QAfterFilterCondition>
      attemptStateIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'attemptState',
        value: '',
      ));
    });
  }

  QueryBuilder<PendingSyncEntity, PendingSyncEntity, QAfterFilterCondition>
      attemptStateIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'attemptState',
        value: '',
      ));
    });
  }

  QueryBuilder<PendingSyncEntity, PendingSyncEntity, QAfterFilterCondition>
      createdAtEqualTo(DateTime value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'createdAt',
        value: value,
      ));
    });
  }

  QueryBuilder<PendingSyncEntity, PendingSyncEntity, QAfterFilterCondition>
      createdAtGreaterThan(
    DateTime value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'createdAt',
        value: value,
      ));
    });
  }

  QueryBuilder<PendingSyncEntity, PendingSyncEntity, QAfterFilterCondition>
      createdAtLessThan(
    DateTime value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'createdAt',
        value: value,
      ));
    });
  }

  QueryBuilder<PendingSyncEntity, PendingSyncEntity, QAfterFilterCondition>
      createdAtBetween(
    DateTime lower,
    DateTime upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'createdAt',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<PendingSyncEntity, PendingSyncEntity, QAfterFilterCondition>
      deduplicationKeyEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'deduplicationKey',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<PendingSyncEntity, PendingSyncEntity, QAfterFilterCondition>
      deduplicationKeyGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'deduplicationKey',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<PendingSyncEntity, PendingSyncEntity, QAfterFilterCondition>
      deduplicationKeyLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'deduplicationKey',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<PendingSyncEntity, PendingSyncEntity, QAfterFilterCondition>
      deduplicationKeyBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'deduplicationKey',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<PendingSyncEntity, PendingSyncEntity, QAfterFilterCondition>
      deduplicationKeyStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'deduplicationKey',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<PendingSyncEntity, PendingSyncEntity, QAfterFilterCondition>
      deduplicationKeyEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'deduplicationKey',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<PendingSyncEntity, PendingSyncEntity, QAfterFilterCondition>
      deduplicationKeyContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'deduplicationKey',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<PendingSyncEntity, PendingSyncEntity, QAfterFilterCondition>
      deduplicationKeyMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'deduplicationKey',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<PendingSyncEntity, PendingSyncEntity, QAfterFilterCondition>
      deduplicationKeyIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'deduplicationKey',
        value: '',
      ));
    });
  }

  QueryBuilder<PendingSyncEntity, PendingSyncEntity, QAfterFilterCondition>
      deduplicationKeyIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'deduplicationKey',
        value: '',
      ));
    });
  }

  QueryBuilder<PendingSyncEntity, PendingSyncEntity, QAfterFilterCondition>
      externalIdEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'externalId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<PendingSyncEntity, PendingSyncEntity, QAfterFilterCondition>
      externalIdGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'externalId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<PendingSyncEntity, PendingSyncEntity, QAfterFilterCondition>
      externalIdLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'externalId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<PendingSyncEntity, PendingSyncEntity, QAfterFilterCondition>
      externalIdBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'externalId',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<PendingSyncEntity, PendingSyncEntity, QAfterFilterCondition>
      externalIdStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'externalId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<PendingSyncEntity, PendingSyncEntity, QAfterFilterCondition>
      externalIdEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'externalId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<PendingSyncEntity, PendingSyncEntity, QAfterFilterCondition>
      externalIdContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'externalId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<PendingSyncEntity, PendingSyncEntity, QAfterFilterCondition>
      externalIdMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'externalId',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<PendingSyncEntity, PendingSyncEntity, QAfterFilterCondition>
      externalIdIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'externalId',
        value: '',
      ));
    });
  }

  QueryBuilder<PendingSyncEntity, PendingSyncEntity, QAfterFilterCondition>
      externalIdIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'externalId',
        value: '',
      ));
    });
  }

  QueryBuilder<PendingSyncEntity, PendingSyncEntity, QAfterFilterCondition>
      idEqualTo(Id value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<PendingSyncEntity, PendingSyncEntity, QAfterFilterCondition>
      idGreaterThan(
    Id value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<PendingSyncEntity, PendingSyncEntity, QAfterFilterCondition>
      idLessThan(
    Id value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<PendingSyncEntity, PendingSyncEntity, QAfterFilterCondition>
      idBetween(
    Id lower,
    Id upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'id',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<PendingSyncEntity, PendingSyncEntity, QAfterFilterCondition>
      kindEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'kind',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<PendingSyncEntity, PendingSyncEntity, QAfterFilterCondition>
      kindGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'kind',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<PendingSyncEntity, PendingSyncEntity, QAfterFilterCondition>
      kindLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'kind',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<PendingSyncEntity, PendingSyncEntity, QAfterFilterCondition>
      kindBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'kind',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<PendingSyncEntity, PendingSyncEntity, QAfterFilterCondition>
      kindStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'kind',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<PendingSyncEntity, PendingSyncEntity, QAfterFilterCondition>
      kindEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'kind',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<PendingSyncEntity, PendingSyncEntity, QAfterFilterCondition>
      kindContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'kind',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<PendingSyncEntity, PendingSyncEntity, QAfterFilterCondition>
      kindMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'kind',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<PendingSyncEntity, PendingSyncEntity, QAfterFilterCondition>
      kindIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'kind',
        value: '',
      ));
    });
  }

  QueryBuilder<PendingSyncEntity, PendingSyncEntity, QAfterFilterCondition>
      kindIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'kind',
        value: '',
      ));
    });
  }

  QueryBuilder<PendingSyncEntity, PendingSyncEntity, QAfterFilterCondition>
      requestCipherTextElementEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'requestCipherText',
        value: value,
      ));
    });
  }

  QueryBuilder<PendingSyncEntity, PendingSyncEntity, QAfterFilterCondition>
      requestCipherTextElementGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'requestCipherText',
        value: value,
      ));
    });
  }

  QueryBuilder<PendingSyncEntity, PendingSyncEntity, QAfterFilterCondition>
      requestCipherTextElementLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'requestCipherText',
        value: value,
      ));
    });
  }

  QueryBuilder<PendingSyncEntity, PendingSyncEntity, QAfterFilterCondition>
      requestCipherTextElementBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'requestCipherText',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<PendingSyncEntity, PendingSyncEntity, QAfterFilterCondition>
      requestCipherTextLengthEqualTo(int length) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'requestCipherText',
        length,
        true,
        length,
        true,
      );
    });
  }

  QueryBuilder<PendingSyncEntity, PendingSyncEntity, QAfterFilterCondition>
      requestCipherTextIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'requestCipherText',
        0,
        true,
        0,
        true,
      );
    });
  }

  QueryBuilder<PendingSyncEntity, PendingSyncEntity, QAfterFilterCondition>
      requestCipherTextIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'requestCipherText',
        0,
        false,
        999999,
        true,
      );
    });
  }

  QueryBuilder<PendingSyncEntity, PendingSyncEntity, QAfterFilterCondition>
      requestCipherTextLengthLessThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'requestCipherText',
        0,
        true,
        length,
        include,
      );
    });
  }

  QueryBuilder<PendingSyncEntity, PendingSyncEntity, QAfterFilterCondition>
      requestCipherTextLengthGreaterThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'requestCipherText',
        length,
        include,
        999999,
        true,
      );
    });
  }

  QueryBuilder<PendingSyncEntity, PendingSyncEntity, QAfterFilterCondition>
      requestCipherTextLengthBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'requestCipherText',
        lower,
        includeLower,
        upper,
        includeUpper,
      );
    });
  }

  QueryBuilder<PendingSyncEntity, PendingSyncEntity, QAfterFilterCondition>
      requestKeyVersionEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'requestKeyVersion',
        value: value,
      ));
    });
  }

  QueryBuilder<PendingSyncEntity, PendingSyncEntity, QAfterFilterCondition>
      requestKeyVersionGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'requestKeyVersion',
        value: value,
      ));
    });
  }

  QueryBuilder<PendingSyncEntity, PendingSyncEntity, QAfterFilterCondition>
      requestKeyVersionLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'requestKeyVersion',
        value: value,
      ));
    });
  }

  QueryBuilder<PendingSyncEntity, PendingSyncEntity, QAfterFilterCondition>
      requestKeyVersionBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'requestKeyVersion',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<PendingSyncEntity, PendingSyncEntity, QAfterFilterCondition>
      requestMacElementEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'requestMac',
        value: value,
      ));
    });
  }

  QueryBuilder<PendingSyncEntity, PendingSyncEntity, QAfterFilterCondition>
      requestMacElementGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'requestMac',
        value: value,
      ));
    });
  }

  QueryBuilder<PendingSyncEntity, PendingSyncEntity, QAfterFilterCondition>
      requestMacElementLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'requestMac',
        value: value,
      ));
    });
  }

  QueryBuilder<PendingSyncEntity, PendingSyncEntity, QAfterFilterCondition>
      requestMacElementBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'requestMac',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<PendingSyncEntity, PendingSyncEntity, QAfterFilterCondition>
      requestMacLengthEqualTo(int length) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'requestMac',
        length,
        true,
        length,
        true,
      );
    });
  }

  QueryBuilder<PendingSyncEntity, PendingSyncEntity, QAfterFilterCondition>
      requestMacIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'requestMac',
        0,
        true,
        0,
        true,
      );
    });
  }

  QueryBuilder<PendingSyncEntity, PendingSyncEntity, QAfterFilterCondition>
      requestMacIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'requestMac',
        0,
        false,
        999999,
        true,
      );
    });
  }

  QueryBuilder<PendingSyncEntity, PendingSyncEntity, QAfterFilterCondition>
      requestMacLengthLessThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'requestMac',
        0,
        true,
        length,
        include,
      );
    });
  }

  QueryBuilder<PendingSyncEntity, PendingSyncEntity, QAfterFilterCondition>
      requestMacLengthGreaterThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'requestMac',
        length,
        include,
        999999,
        true,
      );
    });
  }

  QueryBuilder<PendingSyncEntity, PendingSyncEntity, QAfterFilterCondition>
      requestMacLengthBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'requestMac',
        lower,
        includeLower,
        upper,
        includeUpper,
      );
    });
  }

  QueryBuilder<PendingSyncEntity, PendingSyncEntity, QAfterFilterCondition>
      requestNonceElementEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'requestNonce',
        value: value,
      ));
    });
  }

  QueryBuilder<PendingSyncEntity, PendingSyncEntity, QAfterFilterCondition>
      requestNonceElementGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'requestNonce',
        value: value,
      ));
    });
  }

  QueryBuilder<PendingSyncEntity, PendingSyncEntity, QAfterFilterCondition>
      requestNonceElementLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'requestNonce',
        value: value,
      ));
    });
  }

  QueryBuilder<PendingSyncEntity, PendingSyncEntity, QAfterFilterCondition>
      requestNonceElementBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'requestNonce',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<PendingSyncEntity, PendingSyncEntity, QAfterFilterCondition>
      requestNonceLengthEqualTo(int length) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'requestNonce',
        length,
        true,
        length,
        true,
      );
    });
  }

  QueryBuilder<PendingSyncEntity, PendingSyncEntity, QAfterFilterCondition>
      requestNonceIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'requestNonce',
        0,
        true,
        0,
        true,
      );
    });
  }

  QueryBuilder<PendingSyncEntity, PendingSyncEntity, QAfterFilterCondition>
      requestNonceIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'requestNonce',
        0,
        false,
        999999,
        true,
      );
    });
  }

  QueryBuilder<PendingSyncEntity, PendingSyncEntity, QAfterFilterCondition>
      requestNonceLengthLessThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'requestNonce',
        0,
        true,
        length,
        include,
      );
    });
  }

  QueryBuilder<PendingSyncEntity, PendingSyncEntity, QAfterFilterCondition>
      requestNonceLengthGreaterThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'requestNonce',
        length,
        include,
        999999,
        true,
      );
    });
  }

  QueryBuilder<PendingSyncEntity, PendingSyncEntity, QAfterFilterCondition>
      requestNonceLengthBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'requestNonce',
        lower,
        includeLower,
        upper,
        includeUpper,
      );
    });
  }

  QueryBuilder<PendingSyncEntity, PendingSyncEntity, QAfterFilterCondition>
      uniqueKeyEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'uniqueKey',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<PendingSyncEntity, PendingSyncEntity, QAfterFilterCondition>
      uniqueKeyGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'uniqueKey',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<PendingSyncEntity, PendingSyncEntity, QAfterFilterCondition>
      uniqueKeyLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'uniqueKey',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<PendingSyncEntity, PendingSyncEntity, QAfterFilterCondition>
      uniqueKeyBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'uniqueKey',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<PendingSyncEntity, PendingSyncEntity, QAfterFilterCondition>
      uniqueKeyStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'uniqueKey',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<PendingSyncEntity, PendingSyncEntity, QAfterFilterCondition>
      uniqueKeyEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'uniqueKey',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<PendingSyncEntity, PendingSyncEntity, QAfterFilterCondition>
      uniqueKeyContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'uniqueKey',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<PendingSyncEntity, PendingSyncEntity, QAfterFilterCondition>
      uniqueKeyMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'uniqueKey',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<PendingSyncEntity, PendingSyncEntity, QAfterFilterCondition>
      uniqueKeyIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'uniqueKey',
        value: '',
      ));
    });
  }

  QueryBuilder<PendingSyncEntity, PendingSyncEntity, QAfterFilterCondition>
      uniqueKeyIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'uniqueKey',
        value: '',
      ));
    });
  }
}

extension PendingSyncEntityQueryObject
    on QueryBuilder<PendingSyncEntity, PendingSyncEntity, QFilterCondition> {}

extension PendingSyncEntityQueryLinks
    on QueryBuilder<PendingSyncEntity, PendingSyncEntity, QFilterCondition> {}

extension PendingSyncEntityQuerySortBy
    on QueryBuilder<PendingSyncEntity, PendingSyncEntity, QSortBy> {
  QueryBuilder<PendingSyncEntity, PendingSyncEntity, QAfterSortBy>
      sortByAttemptState() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'attemptState', Sort.asc);
    });
  }

  QueryBuilder<PendingSyncEntity, PendingSyncEntity, QAfterSortBy>
      sortByAttemptStateDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'attemptState', Sort.desc);
    });
  }

  QueryBuilder<PendingSyncEntity, PendingSyncEntity, QAfterSortBy>
      sortByCreatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdAt', Sort.asc);
    });
  }

  QueryBuilder<PendingSyncEntity, PendingSyncEntity, QAfterSortBy>
      sortByCreatedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdAt', Sort.desc);
    });
  }

  QueryBuilder<PendingSyncEntity, PendingSyncEntity, QAfterSortBy>
      sortByDeduplicationKey() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'deduplicationKey', Sort.asc);
    });
  }

  QueryBuilder<PendingSyncEntity, PendingSyncEntity, QAfterSortBy>
      sortByDeduplicationKeyDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'deduplicationKey', Sort.desc);
    });
  }

  QueryBuilder<PendingSyncEntity, PendingSyncEntity, QAfterSortBy>
      sortByExternalId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'externalId', Sort.asc);
    });
  }

  QueryBuilder<PendingSyncEntity, PendingSyncEntity, QAfterSortBy>
      sortByExternalIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'externalId', Sort.desc);
    });
  }

  QueryBuilder<PendingSyncEntity, PendingSyncEntity, QAfterSortBy>
      sortByKind() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'kind', Sort.asc);
    });
  }

  QueryBuilder<PendingSyncEntity, PendingSyncEntity, QAfterSortBy>
      sortByKindDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'kind', Sort.desc);
    });
  }

  QueryBuilder<PendingSyncEntity, PendingSyncEntity, QAfterSortBy>
      sortByRequestKeyVersion() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'requestKeyVersion', Sort.asc);
    });
  }

  QueryBuilder<PendingSyncEntity, PendingSyncEntity, QAfterSortBy>
      sortByRequestKeyVersionDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'requestKeyVersion', Sort.desc);
    });
  }

  QueryBuilder<PendingSyncEntity, PendingSyncEntity, QAfterSortBy>
      sortByUniqueKey() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'uniqueKey', Sort.asc);
    });
  }

  QueryBuilder<PendingSyncEntity, PendingSyncEntity, QAfterSortBy>
      sortByUniqueKeyDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'uniqueKey', Sort.desc);
    });
  }
}

extension PendingSyncEntityQuerySortThenBy
    on QueryBuilder<PendingSyncEntity, PendingSyncEntity, QSortThenBy> {
  QueryBuilder<PendingSyncEntity, PendingSyncEntity, QAfterSortBy>
      thenByAttemptState() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'attemptState', Sort.asc);
    });
  }

  QueryBuilder<PendingSyncEntity, PendingSyncEntity, QAfterSortBy>
      thenByAttemptStateDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'attemptState', Sort.desc);
    });
  }

  QueryBuilder<PendingSyncEntity, PendingSyncEntity, QAfterSortBy>
      thenByCreatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdAt', Sort.asc);
    });
  }

  QueryBuilder<PendingSyncEntity, PendingSyncEntity, QAfterSortBy>
      thenByCreatedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdAt', Sort.desc);
    });
  }

  QueryBuilder<PendingSyncEntity, PendingSyncEntity, QAfterSortBy>
      thenByDeduplicationKey() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'deduplicationKey', Sort.asc);
    });
  }

  QueryBuilder<PendingSyncEntity, PendingSyncEntity, QAfterSortBy>
      thenByDeduplicationKeyDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'deduplicationKey', Sort.desc);
    });
  }

  QueryBuilder<PendingSyncEntity, PendingSyncEntity, QAfterSortBy>
      thenByExternalId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'externalId', Sort.asc);
    });
  }

  QueryBuilder<PendingSyncEntity, PendingSyncEntity, QAfterSortBy>
      thenByExternalIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'externalId', Sort.desc);
    });
  }

  QueryBuilder<PendingSyncEntity, PendingSyncEntity, QAfterSortBy> thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<PendingSyncEntity, PendingSyncEntity, QAfterSortBy>
      thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<PendingSyncEntity, PendingSyncEntity, QAfterSortBy>
      thenByKind() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'kind', Sort.asc);
    });
  }

  QueryBuilder<PendingSyncEntity, PendingSyncEntity, QAfterSortBy>
      thenByKindDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'kind', Sort.desc);
    });
  }

  QueryBuilder<PendingSyncEntity, PendingSyncEntity, QAfterSortBy>
      thenByRequestKeyVersion() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'requestKeyVersion', Sort.asc);
    });
  }

  QueryBuilder<PendingSyncEntity, PendingSyncEntity, QAfterSortBy>
      thenByRequestKeyVersionDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'requestKeyVersion', Sort.desc);
    });
  }

  QueryBuilder<PendingSyncEntity, PendingSyncEntity, QAfterSortBy>
      thenByUniqueKey() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'uniqueKey', Sort.asc);
    });
  }

  QueryBuilder<PendingSyncEntity, PendingSyncEntity, QAfterSortBy>
      thenByUniqueKeyDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'uniqueKey', Sort.desc);
    });
  }
}

extension PendingSyncEntityQueryWhereDistinct
    on QueryBuilder<PendingSyncEntity, PendingSyncEntity, QDistinct> {
  QueryBuilder<PendingSyncEntity, PendingSyncEntity, QDistinct>
      distinctByAttemptState({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'attemptState', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<PendingSyncEntity, PendingSyncEntity, QDistinct>
      distinctByCreatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'createdAt');
    });
  }

  QueryBuilder<PendingSyncEntity, PendingSyncEntity, QDistinct>
      distinctByDeduplicationKey({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'deduplicationKey',
          caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<PendingSyncEntity, PendingSyncEntity, QDistinct>
      distinctByExternalId({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'externalId', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<PendingSyncEntity, PendingSyncEntity, QDistinct> distinctByKind(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'kind', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<PendingSyncEntity, PendingSyncEntity, QDistinct>
      distinctByRequestCipherText() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'requestCipherText');
    });
  }

  QueryBuilder<PendingSyncEntity, PendingSyncEntity, QDistinct>
      distinctByRequestKeyVersion() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'requestKeyVersion');
    });
  }

  QueryBuilder<PendingSyncEntity, PendingSyncEntity, QDistinct>
      distinctByRequestMac() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'requestMac');
    });
  }

  QueryBuilder<PendingSyncEntity, PendingSyncEntity, QDistinct>
      distinctByRequestNonce() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'requestNonce');
    });
  }

  QueryBuilder<PendingSyncEntity, PendingSyncEntity, QDistinct>
      distinctByUniqueKey({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'uniqueKey', caseSensitive: caseSensitive);
    });
  }
}

extension PendingSyncEntityQueryProperty
    on QueryBuilder<PendingSyncEntity, PendingSyncEntity, QQueryProperty> {
  QueryBuilder<PendingSyncEntity, int, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<PendingSyncEntity, String, QQueryOperations>
      attemptStateProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'attemptState');
    });
  }

  QueryBuilder<PendingSyncEntity, DateTime, QQueryOperations>
      createdAtProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'createdAt');
    });
  }

  QueryBuilder<PendingSyncEntity, String, QQueryOperations>
      deduplicationKeyProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'deduplicationKey');
    });
  }

  QueryBuilder<PendingSyncEntity, String, QQueryOperations>
      externalIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'externalId');
    });
  }

  QueryBuilder<PendingSyncEntity, String, QQueryOperations> kindProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'kind');
    });
  }

  QueryBuilder<PendingSyncEntity, List<int>, QQueryOperations>
      requestCipherTextProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'requestCipherText');
    });
  }

  QueryBuilder<PendingSyncEntity, int, QQueryOperations>
      requestKeyVersionProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'requestKeyVersion');
    });
  }

  QueryBuilder<PendingSyncEntity, List<int>, QQueryOperations>
      requestMacProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'requestMac');
    });
  }

  QueryBuilder<PendingSyncEntity, List<int>, QQueryOperations>
      requestNonceProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'requestNonce');
    });
  }

  QueryBuilder<PendingSyncEntity, String, QQueryOperations>
      uniqueKeyProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'uniqueKey');
    });
  }
}

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

extension GetPrivacyAuditRecordEntityCollection on Isar {
  IsarCollection<PrivacyAuditRecordEntity> get privacyAuditRecordEntitys =>
      this.collection();
}

const PrivacyAuditRecordEntitySchema = CollectionSchema(
  name: r'PrivacyAuditRecordEntity',
  id: 2359085621272973715,
  properties: {
    r'categorySetJson': PropertySchema(
      id: 0,
      name: r'categorySetJson',
      type: IsarType.string,
    ),
    r'completedAt': PropertySchema(
      id: 1,
      name: r'completedAt',
      type: IsarType.dateTime,
    ),
    r'eventType': PropertySchema(
      id: 2,
      name: r'eventType',
      type: IsarType.string,
    ),
    r'externalId': PropertySchema(
      id: 3,
      name: r'externalId',
      type: IsarType.string,
    ),
    r'purpose': PropertySchema(
      id: 4,
      name: r'purpose',
      type: IsarType.string,
    ),
    r'recipient': PropertySchema(
      id: 5,
      name: r'recipient',
      type: IsarType.string,
    )
  },
  estimateSize: _privacyAuditRecordEntityEstimateSize,
  serialize: _privacyAuditRecordEntitySerialize,
  deserialize: _privacyAuditRecordEntityDeserialize,
  deserializeProp: _privacyAuditRecordEntityDeserializeProp,
  idName: r'id',
  indexes: {
    r'externalId': IndexSchema(
      id: 8629824136592255998,
      name: r'externalId',
      unique: true,
      replace: true,
      properties: [
        IndexPropertySchema(
          name: r'externalId',
          type: IndexType.hash,
          caseSensitive: true,
        )
      ],
    )
  },
  links: {},
  embeddedSchemas: {},
  getId: _privacyAuditRecordEntityGetId,
  getLinks: _privacyAuditRecordEntityGetLinks,
  attach: _privacyAuditRecordEntityAttach,
  version: '3.4.1',
);

int _privacyAuditRecordEntityEstimateSize(
  PrivacyAuditRecordEntity object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  bytesCount += 3 + object.categorySetJson.length * 3;
  bytesCount += 3 + object.eventType.length * 3;
  bytesCount += 3 + object.externalId.length * 3;
  {
    final value = object.purpose;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  {
    final value = object.recipient;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  return bytesCount;
}

void _privacyAuditRecordEntitySerialize(
  PrivacyAuditRecordEntity object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeString(offsets[0], object.categorySetJson);
  writer.writeDateTime(offsets[1], object.completedAt);
  writer.writeString(offsets[2], object.eventType);
  writer.writeString(offsets[3], object.externalId);
  writer.writeString(offsets[4], object.purpose);
  writer.writeString(offsets[5], object.recipient);
}

PrivacyAuditRecordEntity _privacyAuditRecordEntityDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = PrivacyAuditRecordEntity();
  object.categorySetJson = reader.readString(offsets[0]);
  object.completedAt = reader.readDateTime(offsets[1]);
  object.eventType = reader.readString(offsets[2]);
  object.externalId = reader.readString(offsets[3]);
  object.id = id;
  object.purpose = reader.readStringOrNull(offsets[4]);
  object.recipient = reader.readStringOrNull(offsets[5]);
  return object;
}

P _privacyAuditRecordEntityDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readString(offset)) as P;
    case 1:
      return (reader.readDateTime(offset)) as P;
    case 2:
      return (reader.readString(offset)) as P;
    case 3:
      return (reader.readString(offset)) as P;
    case 4:
      return (reader.readStringOrNull(offset)) as P;
    case 5:
      return (reader.readStringOrNull(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

Id _privacyAuditRecordEntityGetId(PrivacyAuditRecordEntity object) {
  return object.id;
}

List<IsarLinkBase<dynamic>> _privacyAuditRecordEntityGetLinks(
    PrivacyAuditRecordEntity object) {
  return [];
}

void _privacyAuditRecordEntityAttach(
    IsarCollection<dynamic> col, Id id, PrivacyAuditRecordEntity object) {
  object.id = id;
}

extension PrivacyAuditRecordEntityByIndex
    on IsarCollection<PrivacyAuditRecordEntity> {
  Future<PrivacyAuditRecordEntity?> getByExternalId(String externalId) {
    return getByIndex(r'externalId', [externalId]);
  }

  PrivacyAuditRecordEntity? getByExternalIdSync(String externalId) {
    return getByIndexSync(r'externalId', [externalId]);
  }

  Future<bool> deleteByExternalId(String externalId) {
    return deleteByIndex(r'externalId', [externalId]);
  }

  bool deleteByExternalIdSync(String externalId) {
    return deleteByIndexSync(r'externalId', [externalId]);
  }

  Future<List<PrivacyAuditRecordEntity?>> getAllByExternalId(
      List<String> externalIdValues) {
    final values = externalIdValues.map((e) => [e]).toList();
    return getAllByIndex(r'externalId', values);
  }

  List<PrivacyAuditRecordEntity?> getAllByExternalIdSync(
      List<String> externalIdValues) {
    final values = externalIdValues.map((e) => [e]).toList();
    return getAllByIndexSync(r'externalId', values);
  }

  Future<int> deleteAllByExternalId(List<String> externalIdValues) {
    final values = externalIdValues.map((e) => [e]).toList();
    return deleteAllByIndex(r'externalId', values);
  }

  int deleteAllByExternalIdSync(List<String> externalIdValues) {
    final values = externalIdValues.map((e) => [e]).toList();
    return deleteAllByIndexSync(r'externalId', values);
  }

  Future<Id> putByExternalId(PrivacyAuditRecordEntity object) {
    return putByIndex(r'externalId', object);
  }

  Id putByExternalIdSync(PrivacyAuditRecordEntity object,
      {bool saveLinks = true}) {
    return putByIndexSync(r'externalId', object, saveLinks: saveLinks);
  }

  Future<List<Id>> putAllByExternalId(List<PrivacyAuditRecordEntity> objects) {
    return putAllByIndex(r'externalId', objects);
  }

  List<Id> putAllByExternalIdSync(List<PrivacyAuditRecordEntity> objects,
      {bool saveLinks = true}) {
    return putAllByIndexSync(r'externalId', objects, saveLinks: saveLinks);
  }
}

extension PrivacyAuditRecordEntityQueryWhereSort on QueryBuilder<
    PrivacyAuditRecordEntity, PrivacyAuditRecordEntity, QWhere> {
  QueryBuilder<PrivacyAuditRecordEntity, PrivacyAuditRecordEntity, QAfterWhere>
      anyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }
}

extension PrivacyAuditRecordEntityQueryWhere on QueryBuilder<
    PrivacyAuditRecordEntity, PrivacyAuditRecordEntity, QWhereClause> {
  QueryBuilder<PrivacyAuditRecordEntity, PrivacyAuditRecordEntity,
      QAfterWhereClause> idEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: id,
        upper: id,
      ));
    });
  }

  QueryBuilder<PrivacyAuditRecordEntity, PrivacyAuditRecordEntity,
      QAfterWhereClause> idNotEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(
              IdWhereClause.lessThan(upper: id, includeUpper: false),
            )
            .addWhereClause(
              IdWhereClause.greaterThan(lower: id, includeLower: false),
            );
      } else {
        return query
            .addWhereClause(
              IdWhereClause.greaterThan(lower: id, includeLower: false),
            )
            .addWhereClause(
              IdWhereClause.lessThan(upper: id, includeUpper: false),
            );
      }
    });
  }

  QueryBuilder<PrivacyAuditRecordEntity, PrivacyAuditRecordEntity,
      QAfterWhereClause> idGreaterThan(Id id, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: id, includeLower: include),
      );
    });
  }

  QueryBuilder<PrivacyAuditRecordEntity, PrivacyAuditRecordEntity,
      QAfterWhereClause> idLessThan(Id id, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: id, includeUpper: include),
      );
    });
  }

  QueryBuilder<PrivacyAuditRecordEntity, PrivacyAuditRecordEntity,
      QAfterWhereClause> idBetween(
    Id lowerId,
    Id upperId, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: lowerId,
        includeLower: includeLower,
        upper: upperId,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<PrivacyAuditRecordEntity, PrivacyAuditRecordEntity,
      QAfterWhereClause> externalIdEqualTo(String externalId) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.equalTo(
        indexName: r'externalId',
        value: [externalId],
      ));
    });
  }

  QueryBuilder<PrivacyAuditRecordEntity, PrivacyAuditRecordEntity,
      QAfterWhereClause> externalIdNotEqualTo(String externalId) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'externalId',
              lower: [],
              upper: [externalId],
              includeUpper: false,
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'externalId',
              lower: [externalId],
              includeLower: false,
              upper: [],
            ));
      } else {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'externalId',
              lower: [externalId],
              includeLower: false,
              upper: [],
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'externalId',
              lower: [],
              upper: [externalId],
              includeUpper: false,
            ));
      }
    });
  }
}

extension PrivacyAuditRecordEntityQueryFilter on QueryBuilder<
    PrivacyAuditRecordEntity, PrivacyAuditRecordEntity, QFilterCondition> {
  QueryBuilder<PrivacyAuditRecordEntity, PrivacyAuditRecordEntity,
      QAfterFilterCondition> categorySetJsonEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'categorySetJson',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<PrivacyAuditRecordEntity, PrivacyAuditRecordEntity,
      QAfterFilterCondition> categorySetJsonGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'categorySetJson',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<PrivacyAuditRecordEntity, PrivacyAuditRecordEntity,
      QAfterFilterCondition> categorySetJsonLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'categorySetJson',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<PrivacyAuditRecordEntity, PrivacyAuditRecordEntity,
      QAfterFilterCondition> categorySetJsonBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'categorySetJson',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<PrivacyAuditRecordEntity, PrivacyAuditRecordEntity,
      QAfterFilterCondition> categorySetJsonStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'categorySetJson',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<PrivacyAuditRecordEntity, PrivacyAuditRecordEntity,
      QAfterFilterCondition> categorySetJsonEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'categorySetJson',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<PrivacyAuditRecordEntity, PrivacyAuditRecordEntity,
          QAfterFilterCondition>
      categorySetJsonContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'categorySetJson',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<PrivacyAuditRecordEntity, PrivacyAuditRecordEntity,
          QAfterFilterCondition>
      categorySetJsonMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'categorySetJson',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<PrivacyAuditRecordEntity, PrivacyAuditRecordEntity,
      QAfterFilterCondition> categorySetJsonIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'categorySetJson',
        value: '',
      ));
    });
  }

  QueryBuilder<PrivacyAuditRecordEntity, PrivacyAuditRecordEntity,
      QAfterFilterCondition> categorySetJsonIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'categorySetJson',
        value: '',
      ));
    });
  }

  QueryBuilder<PrivacyAuditRecordEntity, PrivacyAuditRecordEntity,
      QAfterFilterCondition> completedAtEqualTo(DateTime value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'completedAt',
        value: value,
      ));
    });
  }

  QueryBuilder<PrivacyAuditRecordEntity, PrivacyAuditRecordEntity,
      QAfterFilterCondition> completedAtGreaterThan(
    DateTime value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'completedAt',
        value: value,
      ));
    });
  }

  QueryBuilder<PrivacyAuditRecordEntity, PrivacyAuditRecordEntity,
      QAfterFilterCondition> completedAtLessThan(
    DateTime value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'completedAt',
        value: value,
      ));
    });
  }

  QueryBuilder<PrivacyAuditRecordEntity, PrivacyAuditRecordEntity,
      QAfterFilterCondition> completedAtBetween(
    DateTime lower,
    DateTime upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'completedAt',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<PrivacyAuditRecordEntity, PrivacyAuditRecordEntity,
      QAfterFilterCondition> eventTypeEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'eventType',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<PrivacyAuditRecordEntity, PrivacyAuditRecordEntity,
      QAfterFilterCondition> eventTypeGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'eventType',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<PrivacyAuditRecordEntity, PrivacyAuditRecordEntity,
      QAfterFilterCondition> eventTypeLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'eventType',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<PrivacyAuditRecordEntity, PrivacyAuditRecordEntity,
      QAfterFilterCondition> eventTypeBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'eventType',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<PrivacyAuditRecordEntity, PrivacyAuditRecordEntity,
      QAfterFilterCondition> eventTypeStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'eventType',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<PrivacyAuditRecordEntity, PrivacyAuditRecordEntity,
      QAfterFilterCondition> eventTypeEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'eventType',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<PrivacyAuditRecordEntity, PrivacyAuditRecordEntity,
          QAfterFilterCondition>
      eventTypeContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'eventType',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<PrivacyAuditRecordEntity, PrivacyAuditRecordEntity,
          QAfterFilterCondition>
      eventTypeMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'eventType',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<PrivacyAuditRecordEntity, PrivacyAuditRecordEntity,
      QAfterFilterCondition> eventTypeIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'eventType',
        value: '',
      ));
    });
  }

  QueryBuilder<PrivacyAuditRecordEntity, PrivacyAuditRecordEntity,
      QAfterFilterCondition> eventTypeIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'eventType',
        value: '',
      ));
    });
  }

  QueryBuilder<PrivacyAuditRecordEntity, PrivacyAuditRecordEntity,
      QAfterFilterCondition> externalIdEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'externalId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<PrivacyAuditRecordEntity, PrivacyAuditRecordEntity,
      QAfterFilterCondition> externalIdGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'externalId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<PrivacyAuditRecordEntity, PrivacyAuditRecordEntity,
      QAfterFilterCondition> externalIdLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'externalId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<PrivacyAuditRecordEntity, PrivacyAuditRecordEntity,
      QAfterFilterCondition> externalIdBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'externalId',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<PrivacyAuditRecordEntity, PrivacyAuditRecordEntity,
      QAfterFilterCondition> externalIdStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'externalId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<PrivacyAuditRecordEntity, PrivacyAuditRecordEntity,
      QAfterFilterCondition> externalIdEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'externalId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<PrivacyAuditRecordEntity, PrivacyAuditRecordEntity,
          QAfterFilterCondition>
      externalIdContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'externalId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<PrivacyAuditRecordEntity, PrivacyAuditRecordEntity,
          QAfterFilterCondition>
      externalIdMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'externalId',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<PrivacyAuditRecordEntity, PrivacyAuditRecordEntity,
      QAfterFilterCondition> externalIdIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'externalId',
        value: '',
      ));
    });
  }

  QueryBuilder<PrivacyAuditRecordEntity, PrivacyAuditRecordEntity,
      QAfterFilterCondition> externalIdIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'externalId',
        value: '',
      ));
    });
  }

  QueryBuilder<PrivacyAuditRecordEntity, PrivacyAuditRecordEntity,
      QAfterFilterCondition> idEqualTo(Id value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<PrivacyAuditRecordEntity, PrivacyAuditRecordEntity,
      QAfterFilterCondition> idGreaterThan(
    Id value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<PrivacyAuditRecordEntity, PrivacyAuditRecordEntity,
      QAfterFilterCondition> idLessThan(
    Id value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<PrivacyAuditRecordEntity, PrivacyAuditRecordEntity,
      QAfterFilterCondition> idBetween(
    Id lower,
    Id upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'id',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<PrivacyAuditRecordEntity, PrivacyAuditRecordEntity,
      QAfterFilterCondition> purposeIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'purpose',
      ));
    });
  }

  QueryBuilder<PrivacyAuditRecordEntity, PrivacyAuditRecordEntity,
      QAfterFilterCondition> purposeIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'purpose',
      ));
    });
  }

  QueryBuilder<PrivacyAuditRecordEntity, PrivacyAuditRecordEntity,
      QAfterFilterCondition> purposeEqualTo(
    String? value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'purpose',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<PrivacyAuditRecordEntity, PrivacyAuditRecordEntity,
      QAfterFilterCondition> purposeGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'purpose',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<PrivacyAuditRecordEntity, PrivacyAuditRecordEntity,
      QAfterFilterCondition> purposeLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'purpose',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<PrivacyAuditRecordEntity, PrivacyAuditRecordEntity,
      QAfterFilterCondition> purposeBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'purpose',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<PrivacyAuditRecordEntity, PrivacyAuditRecordEntity,
      QAfterFilterCondition> purposeStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'purpose',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<PrivacyAuditRecordEntity, PrivacyAuditRecordEntity,
      QAfterFilterCondition> purposeEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'purpose',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<PrivacyAuditRecordEntity, PrivacyAuditRecordEntity,
          QAfterFilterCondition>
      purposeContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'purpose',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<PrivacyAuditRecordEntity, PrivacyAuditRecordEntity,
          QAfterFilterCondition>
      purposeMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'purpose',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<PrivacyAuditRecordEntity, PrivacyAuditRecordEntity,
      QAfterFilterCondition> purposeIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'purpose',
        value: '',
      ));
    });
  }

  QueryBuilder<PrivacyAuditRecordEntity, PrivacyAuditRecordEntity,
      QAfterFilterCondition> purposeIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'purpose',
        value: '',
      ));
    });
  }

  QueryBuilder<PrivacyAuditRecordEntity, PrivacyAuditRecordEntity,
      QAfterFilterCondition> recipientIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'recipient',
      ));
    });
  }

  QueryBuilder<PrivacyAuditRecordEntity, PrivacyAuditRecordEntity,
      QAfterFilterCondition> recipientIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'recipient',
      ));
    });
  }

  QueryBuilder<PrivacyAuditRecordEntity, PrivacyAuditRecordEntity,
      QAfterFilterCondition> recipientEqualTo(
    String? value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'recipient',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<PrivacyAuditRecordEntity, PrivacyAuditRecordEntity,
      QAfterFilterCondition> recipientGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'recipient',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<PrivacyAuditRecordEntity, PrivacyAuditRecordEntity,
      QAfterFilterCondition> recipientLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'recipient',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<PrivacyAuditRecordEntity, PrivacyAuditRecordEntity,
      QAfterFilterCondition> recipientBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'recipient',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<PrivacyAuditRecordEntity, PrivacyAuditRecordEntity,
      QAfterFilterCondition> recipientStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'recipient',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<PrivacyAuditRecordEntity, PrivacyAuditRecordEntity,
      QAfterFilterCondition> recipientEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'recipient',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<PrivacyAuditRecordEntity, PrivacyAuditRecordEntity,
          QAfterFilterCondition>
      recipientContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'recipient',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<PrivacyAuditRecordEntity, PrivacyAuditRecordEntity,
          QAfterFilterCondition>
      recipientMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'recipient',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<PrivacyAuditRecordEntity, PrivacyAuditRecordEntity,
      QAfterFilterCondition> recipientIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'recipient',
        value: '',
      ));
    });
  }

  QueryBuilder<PrivacyAuditRecordEntity, PrivacyAuditRecordEntity,
      QAfterFilterCondition> recipientIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'recipient',
        value: '',
      ));
    });
  }
}

extension PrivacyAuditRecordEntityQueryObject on QueryBuilder<
    PrivacyAuditRecordEntity, PrivacyAuditRecordEntity, QFilterCondition> {}

extension PrivacyAuditRecordEntityQueryLinks on QueryBuilder<
    PrivacyAuditRecordEntity, PrivacyAuditRecordEntity, QFilterCondition> {}

extension PrivacyAuditRecordEntityQuerySortBy on QueryBuilder<
    PrivacyAuditRecordEntity, PrivacyAuditRecordEntity, QSortBy> {
  QueryBuilder<PrivacyAuditRecordEntity, PrivacyAuditRecordEntity, QAfterSortBy>
      sortByCategorySetJson() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'categorySetJson', Sort.asc);
    });
  }

  QueryBuilder<PrivacyAuditRecordEntity, PrivacyAuditRecordEntity, QAfterSortBy>
      sortByCategorySetJsonDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'categorySetJson', Sort.desc);
    });
  }

  QueryBuilder<PrivacyAuditRecordEntity, PrivacyAuditRecordEntity, QAfterSortBy>
      sortByCompletedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'completedAt', Sort.asc);
    });
  }

  QueryBuilder<PrivacyAuditRecordEntity, PrivacyAuditRecordEntity, QAfterSortBy>
      sortByCompletedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'completedAt', Sort.desc);
    });
  }

  QueryBuilder<PrivacyAuditRecordEntity, PrivacyAuditRecordEntity, QAfterSortBy>
      sortByEventType() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'eventType', Sort.asc);
    });
  }

  QueryBuilder<PrivacyAuditRecordEntity, PrivacyAuditRecordEntity, QAfterSortBy>
      sortByEventTypeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'eventType', Sort.desc);
    });
  }

  QueryBuilder<PrivacyAuditRecordEntity, PrivacyAuditRecordEntity, QAfterSortBy>
      sortByExternalId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'externalId', Sort.asc);
    });
  }

  QueryBuilder<PrivacyAuditRecordEntity, PrivacyAuditRecordEntity, QAfterSortBy>
      sortByExternalIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'externalId', Sort.desc);
    });
  }

  QueryBuilder<PrivacyAuditRecordEntity, PrivacyAuditRecordEntity, QAfterSortBy>
      sortByPurpose() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'purpose', Sort.asc);
    });
  }

  QueryBuilder<PrivacyAuditRecordEntity, PrivacyAuditRecordEntity, QAfterSortBy>
      sortByPurposeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'purpose', Sort.desc);
    });
  }

  QueryBuilder<PrivacyAuditRecordEntity, PrivacyAuditRecordEntity, QAfterSortBy>
      sortByRecipient() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'recipient', Sort.asc);
    });
  }

  QueryBuilder<PrivacyAuditRecordEntity, PrivacyAuditRecordEntity, QAfterSortBy>
      sortByRecipientDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'recipient', Sort.desc);
    });
  }
}

extension PrivacyAuditRecordEntityQuerySortThenBy on QueryBuilder<
    PrivacyAuditRecordEntity, PrivacyAuditRecordEntity, QSortThenBy> {
  QueryBuilder<PrivacyAuditRecordEntity, PrivacyAuditRecordEntity, QAfterSortBy>
      thenByCategorySetJson() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'categorySetJson', Sort.asc);
    });
  }

  QueryBuilder<PrivacyAuditRecordEntity, PrivacyAuditRecordEntity, QAfterSortBy>
      thenByCategorySetJsonDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'categorySetJson', Sort.desc);
    });
  }

  QueryBuilder<PrivacyAuditRecordEntity, PrivacyAuditRecordEntity, QAfterSortBy>
      thenByCompletedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'completedAt', Sort.asc);
    });
  }

  QueryBuilder<PrivacyAuditRecordEntity, PrivacyAuditRecordEntity, QAfterSortBy>
      thenByCompletedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'completedAt', Sort.desc);
    });
  }

  QueryBuilder<PrivacyAuditRecordEntity, PrivacyAuditRecordEntity, QAfterSortBy>
      thenByEventType() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'eventType', Sort.asc);
    });
  }

  QueryBuilder<PrivacyAuditRecordEntity, PrivacyAuditRecordEntity, QAfterSortBy>
      thenByEventTypeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'eventType', Sort.desc);
    });
  }

  QueryBuilder<PrivacyAuditRecordEntity, PrivacyAuditRecordEntity, QAfterSortBy>
      thenByExternalId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'externalId', Sort.asc);
    });
  }

  QueryBuilder<PrivacyAuditRecordEntity, PrivacyAuditRecordEntity, QAfterSortBy>
      thenByExternalIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'externalId', Sort.desc);
    });
  }

  QueryBuilder<PrivacyAuditRecordEntity, PrivacyAuditRecordEntity, QAfterSortBy>
      thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<PrivacyAuditRecordEntity, PrivacyAuditRecordEntity, QAfterSortBy>
      thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<PrivacyAuditRecordEntity, PrivacyAuditRecordEntity, QAfterSortBy>
      thenByPurpose() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'purpose', Sort.asc);
    });
  }

  QueryBuilder<PrivacyAuditRecordEntity, PrivacyAuditRecordEntity, QAfterSortBy>
      thenByPurposeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'purpose', Sort.desc);
    });
  }

  QueryBuilder<PrivacyAuditRecordEntity, PrivacyAuditRecordEntity, QAfterSortBy>
      thenByRecipient() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'recipient', Sort.asc);
    });
  }

  QueryBuilder<PrivacyAuditRecordEntity, PrivacyAuditRecordEntity, QAfterSortBy>
      thenByRecipientDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'recipient', Sort.desc);
    });
  }
}

extension PrivacyAuditRecordEntityQueryWhereDistinct on QueryBuilder<
    PrivacyAuditRecordEntity, PrivacyAuditRecordEntity, QDistinct> {
  QueryBuilder<PrivacyAuditRecordEntity, PrivacyAuditRecordEntity, QDistinct>
      distinctByCategorySetJson({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'categorySetJson',
          caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<PrivacyAuditRecordEntity, PrivacyAuditRecordEntity, QDistinct>
      distinctByCompletedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'completedAt');
    });
  }

  QueryBuilder<PrivacyAuditRecordEntity, PrivacyAuditRecordEntity, QDistinct>
      distinctByEventType({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'eventType', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<PrivacyAuditRecordEntity, PrivacyAuditRecordEntity, QDistinct>
      distinctByExternalId({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'externalId', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<PrivacyAuditRecordEntity, PrivacyAuditRecordEntity, QDistinct>
      distinctByPurpose({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'purpose', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<PrivacyAuditRecordEntity, PrivacyAuditRecordEntity, QDistinct>
      distinctByRecipient({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'recipient', caseSensitive: caseSensitive);
    });
  }
}

extension PrivacyAuditRecordEntityQueryProperty on QueryBuilder<
    PrivacyAuditRecordEntity, PrivacyAuditRecordEntity, QQueryProperty> {
  QueryBuilder<PrivacyAuditRecordEntity, int, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<PrivacyAuditRecordEntity, String, QQueryOperations>
      categorySetJsonProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'categorySetJson');
    });
  }

  QueryBuilder<PrivacyAuditRecordEntity, DateTime, QQueryOperations>
      completedAtProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'completedAt');
    });
  }

  QueryBuilder<PrivacyAuditRecordEntity, String, QQueryOperations>
      eventTypeProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'eventType');
    });
  }

  QueryBuilder<PrivacyAuditRecordEntity, String, QQueryOperations>
      externalIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'externalId');
    });
  }

  QueryBuilder<PrivacyAuditRecordEntity, String?, QQueryOperations>
      purposeProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'purpose');
    });
  }

  QueryBuilder<PrivacyAuditRecordEntity, String?, QQueryOperations>
      recipientProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'recipient');
    });
  }
}

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

extension GetActiveCaseEntityCollection on Isar {
  IsarCollection<ActiveCaseEntity> get activeCaseEntitys => this.collection();
}

const ActiveCaseEntitySchema = CollectionSchema(
  name: r'ActiveCaseEntity',
  id: -4169933624222562790,
  properties: {
    r'cipherText': PropertySchema(
      id: 0,
      name: r'cipherText',
      type: IsarType.longList,
    ),
    r'fixedKey': PropertySchema(
      id: 1,
      name: r'fixedKey',
      type: IsarType.string,
    ),
    r'keyVersion': PropertySchema(
      id: 2,
      name: r'keyVersion',
      type: IsarType.long,
    ),
    r'mac': PropertySchema(
      id: 3,
      name: r'mac',
      type: IsarType.longList,
    ),
    r'nonce': PropertySchema(
      id: 4,
      name: r'nonce',
      type: IsarType.longList,
    )
  },
  estimateSize: _activeCaseEntityEstimateSize,
  serialize: _activeCaseEntitySerialize,
  deserialize: _activeCaseEntityDeserialize,
  deserializeProp: _activeCaseEntityDeserializeProp,
  idName: r'id',
  indexes: {
    r'fixedKey': IndexSchema(
      id: -6237498974403247007,
      name: r'fixedKey',
      unique: true,
      replace: true,
      properties: [
        IndexPropertySchema(
          name: r'fixedKey',
          type: IndexType.hash,
          caseSensitive: true,
        )
      ],
    )
  },
  links: {},
  embeddedSchemas: {},
  getId: _activeCaseEntityGetId,
  getLinks: _activeCaseEntityGetLinks,
  attach: _activeCaseEntityAttach,
  version: '3.4.1',
);

int _activeCaseEntityEstimateSize(
  ActiveCaseEntity object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  bytesCount += 3 + object.cipherText.length * 8;
  bytesCount += 3 + object.fixedKey.length * 3;
  bytesCount += 3 + object.mac.length * 8;
  bytesCount += 3 + object.nonce.length * 8;
  return bytesCount;
}

void _activeCaseEntitySerialize(
  ActiveCaseEntity object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeLongList(offsets[0], object.cipherText);
  writer.writeString(offsets[1], object.fixedKey);
  writer.writeLong(offsets[2], object.keyVersion);
  writer.writeLongList(offsets[3], object.mac);
  writer.writeLongList(offsets[4], object.nonce);
}

ActiveCaseEntity _activeCaseEntityDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = ActiveCaseEntity();
  object.cipherText = reader.readLongList(offsets[0]) ?? [];
  object.fixedKey = reader.readString(offsets[1]);
  object.id = id;
  object.keyVersion = reader.readLong(offsets[2]);
  object.mac = reader.readLongList(offsets[3]) ?? [];
  object.nonce = reader.readLongList(offsets[4]) ?? [];
  return object;
}

P _activeCaseEntityDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readLongList(offset) ?? []) as P;
    case 1:
      return (reader.readString(offset)) as P;
    case 2:
      return (reader.readLong(offset)) as P;
    case 3:
      return (reader.readLongList(offset) ?? []) as P;
    case 4:
      return (reader.readLongList(offset) ?? []) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

Id _activeCaseEntityGetId(ActiveCaseEntity object) {
  return object.id;
}

List<IsarLinkBase<dynamic>> _activeCaseEntityGetLinks(ActiveCaseEntity object) {
  return [];
}

void _activeCaseEntityAttach(
    IsarCollection<dynamic> col, Id id, ActiveCaseEntity object) {
  object.id = id;
}

extension ActiveCaseEntityByIndex on IsarCollection<ActiveCaseEntity> {
  Future<ActiveCaseEntity?> getByFixedKey(String fixedKey) {
    return getByIndex(r'fixedKey', [fixedKey]);
  }

  ActiveCaseEntity? getByFixedKeySync(String fixedKey) {
    return getByIndexSync(r'fixedKey', [fixedKey]);
  }

  Future<bool> deleteByFixedKey(String fixedKey) {
    return deleteByIndex(r'fixedKey', [fixedKey]);
  }

  bool deleteByFixedKeySync(String fixedKey) {
    return deleteByIndexSync(r'fixedKey', [fixedKey]);
  }

  Future<List<ActiveCaseEntity?>> getAllByFixedKey(
      List<String> fixedKeyValues) {
    final values = fixedKeyValues.map((e) => [e]).toList();
    return getAllByIndex(r'fixedKey', values);
  }

  List<ActiveCaseEntity?> getAllByFixedKeySync(List<String> fixedKeyValues) {
    final values = fixedKeyValues.map((e) => [e]).toList();
    return getAllByIndexSync(r'fixedKey', values);
  }

  Future<int> deleteAllByFixedKey(List<String> fixedKeyValues) {
    final values = fixedKeyValues.map((e) => [e]).toList();
    return deleteAllByIndex(r'fixedKey', values);
  }

  int deleteAllByFixedKeySync(List<String> fixedKeyValues) {
    final values = fixedKeyValues.map((e) => [e]).toList();
    return deleteAllByIndexSync(r'fixedKey', values);
  }

  Future<Id> putByFixedKey(ActiveCaseEntity object) {
    return putByIndex(r'fixedKey', object);
  }

  Id putByFixedKeySync(ActiveCaseEntity object, {bool saveLinks = true}) {
    return putByIndexSync(r'fixedKey', object, saveLinks: saveLinks);
  }

  Future<List<Id>> putAllByFixedKey(List<ActiveCaseEntity> objects) {
    return putAllByIndex(r'fixedKey', objects);
  }

  List<Id> putAllByFixedKeySync(List<ActiveCaseEntity> objects,
      {bool saveLinks = true}) {
    return putAllByIndexSync(r'fixedKey', objects, saveLinks: saveLinks);
  }
}

extension ActiveCaseEntityQueryWhereSort
    on QueryBuilder<ActiveCaseEntity, ActiveCaseEntity, QWhere> {
  QueryBuilder<ActiveCaseEntity, ActiveCaseEntity, QAfterWhere> anyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }
}

extension ActiveCaseEntityQueryWhere
    on QueryBuilder<ActiveCaseEntity, ActiveCaseEntity, QWhereClause> {
  QueryBuilder<ActiveCaseEntity, ActiveCaseEntity, QAfterWhereClause> idEqualTo(
      Id id) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: id,
        upper: id,
      ));
    });
  }

  QueryBuilder<ActiveCaseEntity, ActiveCaseEntity, QAfterWhereClause>
      idNotEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(
              IdWhereClause.lessThan(upper: id, includeUpper: false),
            )
            .addWhereClause(
              IdWhereClause.greaterThan(lower: id, includeLower: false),
            );
      } else {
        return query
            .addWhereClause(
              IdWhereClause.greaterThan(lower: id, includeLower: false),
            )
            .addWhereClause(
              IdWhereClause.lessThan(upper: id, includeUpper: false),
            );
      }
    });
  }

  QueryBuilder<ActiveCaseEntity, ActiveCaseEntity, QAfterWhereClause>
      idGreaterThan(Id id, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: id, includeLower: include),
      );
    });
  }

  QueryBuilder<ActiveCaseEntity, ActiveCaseEntity, QAfterWhereClause>
      idLessThan(Id id, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: id, includeUpper: include),
      );
    });
  }

  QueryBuilder<ActiveCaseEntity, ActiveCaseEntity, QAfterWhereClause> idBetween(
    Id lowerId,
    Id upperId, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: lowerId,
        includeLower: includeLower,
        upper: upperId,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<ActiveCaseEntity, ActiveCaseEntity, QAfterWhereClause>
      fixedKeyEqualTo(String fixedKey) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.equalTo(
        indexName: r'fixedKey',
        value: [fixedKey],
      ));
    });
  }

  QueryBuilder<ActiveCaseEntity, ActiveCaseEntity, QAfterWhereClause>
      fixedKeyNotEqualTo(String fixedKey) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'fixedKey',
              lower: [],
              upper: [fixedKey],
              includeUpper: false,
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'fixedKey',
              lower: [fixedKey],
              includeLower: false,
              upper: [],
            ));
      } else {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'fixedKey',
              lower: [fixedKey],
              includeLower: false,
              upper: [],
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'fixedKey',
              lower: [],
              upper: [fixedKey],
              includeUpper: false,
            ));
      }
    });
  }
}

extension ActiveCaseEntityQueryFilter
    on QueryBuilder<ActiveCaseEntity, ActiveCaseEntity, QFilterCondition> {
  QueryBuilder<ActiveCaseEntity, ActiveCaseEntity, QAfterFilterCondition>
      cipherTextElementEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'cipherText',
        value: value,
      ));
    });
  }

  QueryBuilder<ActiveCaseEntity, ActiveCaseEntity, QAfterFilterCondition>
      cipherTextElementGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'cipherText',
        value: value,
      ));
    });
  }

  QueryBuilder<ActiveCaseEntity, ActiveCaseEntity, QAfterFilterCondition>
      cipherTextElementLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'cipherText',
        value: value,
      ));
    });
  }

  QueryBuilder<ActiveCaseEntity, ActiveCaseEntity, QAfterFilterCondition>
      cipherTextElementBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'cipherText',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<ActiveCaseEntity, ActiveCaseEntity, QAfterFilterCondition>
      cipherTextLengthEqualTo(int length) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'cipherText',
        length,
        true,
        length,
        true,
      );
    });
  }

  QueryBuilder<ActiveCaseEntity, ActiveCaseEntity, QAfterFilterCondition>
      cipherTextIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'cipherText',
        0,
        true,
        0,
        true,
      );
    });
  }

  QueryBuilder<ActiveCaseEntity, ActiveCaseEntity, QAfterFilterCondition>
      cipherTextIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'cipherText',
        0,
        false,
        999999,
        true,
      );
    });
  }

  QueryBuilder<ActiveCaseEntity, ActiveCaseEntity, QAfterFilterCondition>
      cipherTextLengthLessThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'cipherText',
        0,
        true,
        length,
        include,
      );
    });
  }

  QueryBuilder<ActiveCaseEntity, ActiveCaseEntity, QAfterFilterCondition>
      cipherTextLengthGreaterThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'cipherText',
        length,
        include,
        999999,
        true,
      );
    });
  }

  QueryBuilder<ActiveCaseEntity, ActiveCaseEntity, QAfterFilterCondition>
      cipherTextLengthBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'cipherText',
        lower,
        includeLower,
        upper,
        includeUpper,
      );
    });
  }

  QueryBuilder<ActiveCaseEntity, ActiveCaseEntity, QAfterFilterCondition>
      fixedKeyEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'fixedKey',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ActiveCaseEntity, ActiveCaseEntity, QAfterFilterCondition>
      fixedKeyGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'fixedKey',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ActiveCaseEntity, ActiveCaseEntity, QAfterFilterCondition>
      fixedKeyLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'fixedKey',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ActiveCaseEntity, ActiveCaseEntity, QAfterFilterCondition>
      fixedKeyBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'fixedKey',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ActiveCaseEntity, ActiveCaseEntity, QAfterFilterCondition>
      fixedKeyStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'fixedKey',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ActiveCaseEntity, ActiveCaseEntity, QAfterFilterCondition>
      fixedKeyEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'fixedKey',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ActiveCaseEntity, ActiveCaseEntity, QAfterFilterCondition>
      fixedKeyContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'fixedKey',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ActiveCaseEntity, ActiveCaseEntity, QAfterFilterCondition>
      fixedKeyMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'fixedKey',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ActiveCaseEntity, ActiveCaseEntity, QAfterFilterCondition>
      fixedKeyIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'fixedKey',
        value: '',
      ));
    });
  }

  QueryBuilder<ActiveCaseEntity, ActiveCaseEntity, QAfterFilterCondition>
      fixedKeyIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'fixedKey',
        value: '',
      ));
    });
  }

  QueryBuilder<ActiveCaseEntity, ActiveCaseEntity, QAfterFilterCondition>
      idEqualTo(Id value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<ActiveCaseEntity, ActiveCaseEntity, QAfterFilterCondition>
      idGreaterThan(
    Id value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<ActiveCaseEntity, ActiveCaseEntity, QAfterFilterCondition>
      idLessThan(
    Id value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<ActiveCaseEntity, ActiveCaseEntity, QAfterFilterCondition>
      idBetween(
    Id lower,
    Id upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'id',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<ActiveCaseEntity, ActiveCaseEntity, QAfterFilterCondition>
      keyVersionEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'keyVersion',
        value: value,
      ));
    });
  }

  QueryBuilder<ActiveCaseEntity, ActiveCaseEntity, QAfterFilterCondition>
      keyVersionGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'keyVersion',
        value: value,
      ));
    });
  }

  QueryBuilder<ActiveCaseEntity, ActiveCaseEntity, QAfterFilterCondition>
      keyVersionLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'keyVersion',
        value: value,
      ));
    });
  }

  QueryBuilder<ActiveCaseEntity, ActiveCaseEntity, QAfterFilterCondition>
      keyVersionBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'keyVersion',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<ActiveCaseEntity, ActiveCaseEntity, QAfterFilterCondition>
      macElementEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'mac',
        value: value,
      ));
    });
  }

  QueryBuilder<ActiveCaseEntity, ActiveCaseEntity, QAfterFilterCondition>
      macElementGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'mac',
        value: value,
      ));
    });
  }

  QueryBuilder<ActiveCaseEntity, ActiveCaseEntity, QAfterFilterCondition>
      macElementLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'mac',
        value: value,
      ));
    });
  }

  QueryBuilder<ActiveCaseEntity, ActiveCaseEntity, QAfterFilterCondition>
      macElementBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'mac',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<ActiveCaseEntity, ActiveCaseEntity, QAfterFilterCondition>
      macLengthEqualTo(int length) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'mac',
        length,
        true,
        length,
        true,
      );
    });
  }

  QueryBuilder<ActiveCaseEntity, ActiveCaseEntity, QAfterFilterCondition>
      macIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'mac',
        0,
        true,
        0,
        true,
      );
    });
  }

  QueryBuilder<ActiveCaseEntity, ActiveCaseEntity, QAfterFilterCondition>
      macIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'mac',
        0,
        false,
        999999,
        true,
      );
    });
  }

  QueryBuilder<ActiveCaseEntity, ActiveCaseEntity, QAfterFilterCondition>
      macLengthLessThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'mac',
        0,
        true,
        length,
        include,
      );
    });
  }

  QueryBuilder<ActiveCaseEntity, ActiveCaseEntity, QAfterFilterCondition>
      macLengthGreaterThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'mac',
        length,
        include,
        999999,
        true,
      );
    });
  }

  QueryBuilder<ActiveCaseEntity, ActiveCaseEntity, QAfterFilterCondition>
      macLengthBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'mac',
        lower,
        includeLower,
        upper,
        includeUpper,
      );
    });
  }

  QueryBuilder<ActiveCaseEntity, ActiveCaseEntity, QAfterFilterCondition>
      nonceElementEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'nonce',
        value: value,
      ));
    });
  }

  QueryBuilder<ActiveCaseEntity, ActiveCaseEntity, QAfterFilterCondition>
      nonceElementGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'nonce',
        value: value,
      ));
    });
  }

  QueryBuilder<ActiveCaseEntity, ActiveCaseEntity, QAfterFilterCondition>
      nonceElementLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'nonce',
        value: value,
      ));
    });
  }

  QueryBuilder<ActiveCaseEntity, ActiveCaseEntity, QAfterFilterCondition>
      nonceElementBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'nonce',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<ActiveCaseEntity, ActiveCaseEntity, QAfterFilterCondition>
      nonceLengthEqualTo(int length) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'nonce',
        length,
        true,
        length,
        true,
      );
    });
  }

  QueryBuilder<ActiveCaseEntity, ActiveCaseEntity, QAfterFilterCondition>
      nonceIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'nonce',
        0,
        true,
        0,
        true,
      );
    });
  }

  QueryBuilder<ActiveCaseEntity, ActiveCaseEntity, QAfterFilterCondition>
      nonceIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'nonce',
        0,
        false,
        999999,
        true,
      );
    });
  }

  QueryBuilder<ActiveCaseEntity, ActiveCaseEntity, QAfterFilterCondition>
      nonceLengthLessThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'nonce',
        0,
        true,
        length,
        include,
      );
    });
  }

  QueryBuilder<ActiveCaseEntity, ActiveCaseEntity, QAfterFilterCondition>
      nonceLengthGreaterThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'nonce',
        length,
        include,
        999999,
        true,
      );
    });
  }

  QueryBuilder<ActiveCaseEntity, ActiveCaseEntity, QAfterFilterCondition>
      nonceLengthBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'nonce',
        lower,
        includeLower,
        upper,
        includeUpper,
      );
    });
  }
}

extension ActiveCaseEntityQueryObject
    on QueryBuilder<ActiveCaseEntity, ActiveCaseEntity, QFilterCondition> {}

extension ActiveCaseEntityQueryLinks
    on QueryBuilder<ActiveCaseEntity, ActiveCaseEntity, QFilterCondition> {}

extension ActiveCaseEntityQuerySortBy
    on QueryBuilder<ActiveCaseEntity, ActiveCaseEntity, QSortBy> {
  QueryBuilder<ActiveCaseEntity, ActiveCaseEntity, QAfterSortBy>
      sortByFixedKey() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'fixedKey', Sort.asc);
    });
  }

  QueryBuilder<ActiveCaseEntity, ActiveCaseEntity, QAfterSortBy>
      sortByFixedKeyDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'fixedKey', Sort.desc);
    });
  }

  QueryBuilder<ActiveCaseEntity, ActiveCaseEntity, QAfterSortBy>
      sortByKeyVersion() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'keyVersion', Sort.asc);
    });
  }

  QueryBuilder<ActiveCaseEntity, ActiveCaseEntity, QAfterSortBy>
      sortByKeyVersionDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'keyVersion', Sort.desc);
    });
  }
}

extension ActiveCaseEntityQuerySortThenBy
    on QueryBuilder<ActiveCaseEntity, ActiveCaseEntity, QSortThenBy> {
  QueryBuilder<ActiveCaseEntity, ActiveCaseEntity, QAfterSortBy>
      thenByFixedKey() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'fixedKey', Sort.asc);
    });
  }

  QueryBuilder<ActiveCaseEntity, ActiveCaseEntity, QAfterSortBy>
      thenByFixedKeyDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'fixedKey', Sort.desc);
    });
  }

  QueryBuilder<ActiveCaseEntity, ActiveCaseEntity, QAfterSortBy> thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<ActiveCaseEntity, ActiveCaseEntity, QAfterSortBy>
      thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<ActiveCaseEntity, ActiveCaseEntity, QAfterSortBy>
      thenByKeyVersion() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'keyVersion', Sort.asc);
    });
  }

  QueryBuilder<ActiveCaseEntity, ActiveCaseEntity, QAfterSortBy>
      thenByKeyVersionDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'keyVersion', Sort.desc);
    });
  }
}

extension ActiveCaseEntityQueryWhereDistinct
    on QueryBuilder<ActiveCaseEntity, ActiveCaseEntity, QDistinct> {
  QueryBuilder<ActiveCaseEntity, ActiveCaseEntity, QDistinct>
      distinctByCipherText() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'cipherText');
    });
  }

  QueryBuilder<ActiveCaseEntity, ActiveCaseEntity, QDistinct>
      distinctByFixedKey({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'fixedKey', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<ActiveCaseEntity, ActiveCaseEntity, QDistinct>
      distinctByKeyVersion() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'keyVersion');
    });
  }

  QueryBuilder<ActiveCaseEntity, ActiveCaseEntity, QDistinct> distinctByMac() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'mac');
    });
  }

  QueryBuilder<ActiveCaseEntity, ActiveCaseEntity, QDistinct>
      distinctByNonce() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'nonce');
    });
  }
}

extension ActiveCaseEntityQueryProperty
    on QueryBuilder<ActiveCaseEntity, ActiveCaseEntity, QQueryProperty> {
  QueryBuilder<ActiveCaseEntity, int, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<ActiveCaseEntity, List<int>, QQueryOperations>
      cipherTextProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'cipherText');
    });
  }

  QueryBuilder<ActiveCaseEntity, String, QQueryOperations> fixedKeyProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'fixedKey');
    });
  }

  QueryBuilder<ActiveCaseEntity, int, QQueryOperations> keyVersionProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'keyVersion');
    });
  }

  QueryBuilder<ActiveCaseEntity, List<int>, QQueryOperations> macProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'mac');
    });
  }

  QueryBuilder<ActiveCaseEntity, List<int>, QQueryOperations> nonceProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'nonce');
    });
  }
}

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

extension GetCaseGenerationCacheEntityCollection on Isar {
  IsarCollection<CaseGenerationCacheEntity> get caseGenerationCacheEntitys =>
      this.collection();
}

const CaseGenerationCacheEntitySchema = CollectionSchema(
  name: r'CaseGenerationCacheEntity',
  id: -7986347934549691973,
  properties: {
    r'cipherText': PropertySchema(
      id: 0,
      name: r'cipherText',
      type: IsarType.longList,
    ),
    r'fixedKey': PropertySchema(
      id: 1,
      name: r'fixedKey',
      type: IsarType.string,
    ),
    r'keyVersion': PropertySchema(
      id: 2,
      name: r'keyVersion',
      type: IsarType.long,
    ),
    r'mac': PropertySchema(
      id: 3,
      name: r'mac',
      type: IsarType.longList,
    ),
    r'nonce': PropertySchema(
      id: 4,
      name: r'nonce',
      type: IsarType.longList,
    )
  },
  estimateSize: _caseGenerationCacheEntityEstimateSize,
  serialize: _caseGenerationCacheEntitySerialize,
  deserialize: _caseGenerationCacheEntityDeserialize,
  deserializeProp: _caseGenerationCacheEntityDeserializeProp,
  idName: r'id',
  indexes: {
    r'fixedKey': IndexSchema(
      id: -6237498974403247007,
      name: r'fixedKey',
      unique: true,
      replace: true,
      properties: [
        IndexPropertySchema(
          name: r'fixedKey',
          type: IndexType.hash,
          caseSensitive: true,
        )
      ],
    )
  },
  links: {},
  embeddedSchemas: {},
  getId: _caseGenerationCacheEntityGetId,
  getLinks: _caseGenerationCacheEntityGetLinks,
  attach: _caseGenerationCacheEntityAttach,
  version: '3.4.1',
);

int _caseGenerationCacheEntityEstimateSize(
  CaseGenerationCacheEntity object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  bytesCount += 3 + object.cipherText.length * 8;
  bytesCount += 3 + object.fixedKey.length * 3;
  bytesCount += 3 + object.mac.length * 8;
  bytesCount += 3 + object.nonce.length * 8;
  return bytesCount;
}

void _caseGenerationCacheEntitySerialize(
  CaseGenerationCacheEntity object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeLongList(offsets[0], object.cipherText);
  writer.writeString(offsets[1], object.fixedKey);
  writer.writeLong(offsets[2], object.keyVersion);
  writer.writeLongList(offsets[3], object.mac);
  writer.writeLongList(offsets[4], object.nonce);
}

CaseGenerationCacheEntity _caseGenerationCacheEntityDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = CaseGenerationCacheEntity();
  object.cipherText = reader.readLongList(offsets[0]) ?? [];
  object.fixedKey = reader.readString(offsets[1]);
  object.id = id;
  object.keyVersion = reader.readLong(offsets[2]);
  object.mac = reader.readLongList(offsets[3]) ?? [];
  object.nonce = reader.readLongList(offsets[4]) ?? [];
  return object;
}

P _caseGenerationCacheEntityDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readLongList(offset) ?? []) as P;
    case 1:
      return (reader.readString(offset)) as P;
    case 2:
      return (reader.readLong(offset)) as P;
    case 3:
      return (reader.readLongList(offset) ?? []) as P;
    case 4:
      return (reader.readLongList(offset) ?? []) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

Id _caseGenerationCacheEntityGetId(CaseGenerationCacheEntity object) {
  return object.id;
}

List<IsarLinkBase<dynamic>> _caseGenerationCacheEntityGetLinks(
    CaseGenerationCacheEntity object) {
  return [];
}

void _caseGenerationCacheEntityAttach(
    IsarCollection<dynamic> col, Id id, CaseGenerationCacheEntity object) {
  object.id = id;
}

extension CaseGenerationCacheEntityByIndex
    on IsarCollection<CaseGenerationCacheEntity> {
  Future<CaseGenerationCacheEntity?> getByFixedKey(String fixedKey) {
    return getByIndex(r'fixedKey', [fixedKey]);
  }

  CaseGenerationCacheEntity? getByFixedKeySync(String fixedKey) {
    return getByIndexSync(r'fixedKey', [fixedKey]);
  }

  Future<bool> deleteByFixedKey(String fixedKey) {
    return deleteByIndex(r'fixedKey', [fixedKey]);
  }

  bool deleteByFixedKeySync(String fixedKey) {
    return deleteByIndexSync(r'fixedKey', [fixedKey]);
  }

  Future<List<CaseGenerationCacheEntity?>> getAllByFixedKey(
      List<String> fixedKeyValues) {
    final values = fixedKeyValues.map((e) => [e]).toList();
    return getAllByIndex(r'fixedKey', values);
  }

  List<CaseGenerationCacheEntity?> getAllByFixedKeySync(
      List<String> fixedKeyValues) {
    final values = fixedKeyValues.map((e) => [e]).toList();
    return getAllByIndexSync(r'fixedKey', values);
  }

  Future<int> deleteAllByFixedKey(List<String> fixedKeyValues) {
    final values = fixedKeyValues.map((e) => [e]).toList();
    return deleteAllByIndex(r'fixedKey', values);
  }

  int deleteAllByFixedKeySync(List<String> fixedKeyValues) {
    final values = fixedKeyValues.map((e) => [e]).toList();
    return deleteAllByIndexSync(r'fixedKey', values);
  }

  Future<Id> putByFixedKey(CaseGenerationCacheEntity object) {
    return putByIndex(r'fixedKey', object);
  }

  Id putByFixedKeySync(CaseGenerationCacheEntity object,
      {bool saveLinks = true}) {
    return putByIndexSync(r'fixedKey', object, saveLinks: saveLinks);
  }

  Future<List<Id>> putAllByFixedKey(List<CaseGenerationCacheEntity> objects) {
    return putAllByIndex(r'fixedKey', objects);
  }

  List<Id> putAllByFixedKeySync(List<CaseGenerationCacheEntity> objects,
      {bool saveLinks = true}) {
    return putAllByIndexSync(r'fixedKey', objects, saveLinks: saveLinks);
  }
}

extension CaseGenerationCacheEntityQueryWhereSort on QueryBuilder<
    CaseGenerationCacheEntity, CaseGenerationCacheEntity, QWhere> {
  QueryBuilder<CaseGenerationCacheEntity, CaseGenerationCacheEntity,
      QAfterWhere> anyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }
}

extension CaseGenerationCacheEntityQueryWhere on QueryBuilder<
    CaseGenerationCacheEntity, CaseGenerationCacheEntity, QWhereClause> {
  QueryBuilder<CaseGenerationCacheEntity, CaseGenerationCacheEntity,
      QAfterWhereClause> idEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: id,
        upper: id,
      ));
    });
  }

  QueryBuilder<CaseGenerationCacheEntity, CaseGenerationCacheEntity,
      QAfterWhereClause> idNotEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(
              IdWhereClause.lessThan(upper: id, includeUpper: false),
            )
            .addWhereClause(
              IdWhereClause.greaterThan(lower: id, includeLower: false),
            );
      } else {
        return query
            .addWhereClause(
              IdWhereClause.greaterThan(lower: id, includeLower: false),
            )
            .addWhereClause(
              IdWhereClause.lessThan(upper: id, includeUpper: false),
            );
      }
    });
  }

  QueryBuilder<CaseGenerationCacheEntity, CaseGenerationCacheEntity,
      QAfterWhereClause> idGreaterThan(Id id, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: id, includeLower: include),
      );
    });
  }

  QueryBuilder<CaseGenerationCacheEntity, CaseGenerationCacheEntity,
      QAfterWhereClause> idLessThan(Id id, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: id, includeUpper: include),
      );
    });
  }

  QueryBuilder<CaseGenerationCacheEntity, CaseGenerationCacheEntity,
      QAfterWhereClause> idBetween(
    Id lowerId,
    Id upperId, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: lowerId,
        includeLower: includeLower,
        upper: upperId,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<CaseGenerationCacheEntity, CaseGenerationCacheEntity,
      QAfterWhereClause> fixedKeyEqualTo(String fixedKey) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.equalTo(
        indexName: r'fixedKey',
        value: [fixedKey],
      ));
    });
  }

  QueryBuilder<CaseGenerationCacheEntity, CaseGenerationCacheEntity,
      QAfterWhereClause> fixedKeyNotEqualTo(String fixedKey) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'fixedKey',
              lower: [],
              upper: [fixedKey],
              includeUpper: false,
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'fixedKey',
              lower: [fixedKey],
              includeLower: false,
              upper: [],
            ));
      } else {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'fixedKey',
              lower: [fixedKey],
              includeLower: false,
              upper: [],
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'fixedKey',
              lower: [],
              upper: [fixedKey],
              includeUpper: false,
            ));
      }
    });
  }
}

extension CaseGenerationCacheEntityQueryFilter on QueryBuilder<
    CaseGenerationCacheEntity, CaseGenerationCacheEntity, QFilterCondition> {
  QueryBuilder<CaseGenerationCacheEntity, CaseGenerationCacheEntity,
      QAfterFilterCondition> cipherTextElementEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'cipherText',
        value: value,
      ));
    });
  }

  QueryBuilder<CaseGenerationCacheEntity, CaseGenerationCacheEntity,
      QAfterFilterCondition> cipherTextElementGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'cipherText',
        value: value,
      ));
    });
  }

  QueryBuilder<CaseGenerationCacheEntity, CaseGenerationCacheEntity,
      QAfterFilterCondition> cipherTextElementLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'cipherText',
        value: value,
      ));
    });
  }

  QueryBuilder<CaseGenerationCacheEntity, CaseGenerationCacheEntity,
      QAfterFilterCondition> cipherTextElementBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'cipherText',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<CaseGenerationCacheEntity, CaseGenerationCacheEntity,
      QAfterFilterCondition> cipherTextLengthEqualTo(int length) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'cipherText',
        length,
        true,
        length,
        true,
      );
    });
  }

  QueryBuilder<CaseGenerationCacheEntity, CaseGenerationCacheEntity,
      QAfterFilterCondition> cipherTextIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'cipherText',
        0,
        true,
        0,
        true,
      );
    });
  }

  QueryBuilder<CaseGenerationCacheEntity, CaseGenerationCacheEntity,
      QAfterFilterCondition> cipherTextIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'cipherText',
        0,
        false,
        999999,
        true,
      );
    });
  }

  QueryBuilder<CaseGenerationCacheEntity, CaseGenerationCacheEntity,
      QAfterFilterCondition> cipherTextLengthLessThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'cipherText',
        0,
        true,
        length,
        include,
      );
    });
  }

  QueryBuilder<CaseGenerationCacheEntity, CaseGenerationCacheEntity,
      QAfterFilterCondition> cipherTextLengthGreaterThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'cipherText',
        length,
        include,
        999999,
        true,
      );
    });
  }

  QueryBuilder<CaseGenerationCacheEntity, CaseGenerationCacheEntity,
      QAfterFilterCondition> cipherTextLengthBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'cipherText',
        lower,
        includeLower,
        upper,
        includeUpper,
      );
    });
  }

  QueryBuilder<CaseGenerationCacheEntity, CaseGenerationCacheEntity,
      QAfterFilterCondition> fixedKeyEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'fixedKey',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CaseGenerationCacheEntity, CaseGenerationCacheEntity,
      QAfterFilterCondition> fixedKeyGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'fixedKey',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CaseGenerationCacheEntity, CaseGenerationCacheEntity,
      QAfterFilterCondition> fixedKeyLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'fixedKey',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CaseGenerationCacheEntity, CaseGenerationCacheEntity,
      QAfterFilterCondition> fixedKeyBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'fixedKey',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CaseGenerationCacheEntity, CaseGenerationCacheEntity,
      QAfterFilterCondition> fixedKeyStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'fixedKey',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CaseGenerationCacheEntity, CaseGenerationCacheEntity,
      QAfterFilterCondition> fixedKeyEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'fixedKey',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CaseGenerationCacheEntity, CaseGenerationCacheEntity,
          QAfterFilterCondition>
      fixedKeyContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'fixedKey',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CaseGenerationCacheEntity, CaseGenerationCacheEntity,
          QAfterFilterCondition>
      fixedKeyMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'fixedKey',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CaseGenerationCacheEntity, CaseGenerationCacheEntity,
      QAfterFilterCondition> fixedKeyIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'fixedKey',
        value: '',
      ));
    });
  }

  QueryBuilder<CaseGenerationCacheEntity, CaseGenerationCacheEntity,
      QAfterFilterCondition> fixedKeyIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'fixedKey',
        value: '',
      ));
    });
  }

  QueryBuilder<CaseGenerationCacheEntity, CaseGenerationCacheEntity,
      QAfterFilterCondition> idEqualTo(Id value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<CaseGenerationCacheEntity, CaseGenerationCacheEntity,
      QAfterFilterCondition> idGreaterThan(
    Id value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<CaseGenerationCacheEntity, CaseGenerationCacheEntity,
      QAfterFilterCondition> idLessThan(
    Id value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<CaseGenerationCacheEntity, CaseGenerationCacheEntity,
      QAfterFilterCondition> idBetween(
    Id lower,
    Id upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'id',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<CaseGenerationCacheEntity, CaseGenerationCacheEntity,
      QAfterFilterCondition> keyVersionEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'keyVersion',
        value: value,
      ));
    });
  }

  QueryBuilder<CaseGenerationCacheEntity, CaseGenerationCacheEntity,
      QAfterFilterCondition> keyVersionGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'keyVersion',
        value: value,
      ));
    });
  }

  QueryBuilder<CaseGenerationCacheEntity, CaseGenerationCacheEntity,
      QAfterFilterCondition> keyVersionLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'keyVersion',
        value: value,
      ));
    });
  }

  QueryBuilder<CaseGenerationCacheEntity, CaseGenerationCacheEntity,
      QAfterFilterCondition> keyVersionBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'keyVersion',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<CaseGenerationCacheEntity, CaseGenerationCacheEntity,
      QAfterFilterCondition> macElementEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'mac',
        value: value,
      ));
    });
  }

  QueryBuilder<CaseGenerationCacheEntity, CaseGenerationCacheEntity,
      QAfterFilterCondition> macElementGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'mac',
        value: value,
      ));
    });
  }

  QueryBuilder<CaseGenerationCacheEntity, CaseGenerationCacheEntity,
      QAfterFilterCondition> macElementLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'mac',
        value: value,
      ));
    });
  }

  QueryBuilder<CaseGenerationCacheEntity, CaseGenerationCacheEntity,
      QAfterFilterCondition> macElementBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'mac',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<CaseGenerationCacheEntity, CaseGenerationCacheEntity,
      QAfterFilterCondition> macLengthEqualTo(int length) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'mac',
        length,
        true,
        length,
        true,
      );
    });
  }

  QueryBuilder<CaseGenerationCacheEntity, CaseGenerationCacheEntity,
      QAfterFilterCondition> macIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'mac',
        0,
        true,
        0,
        true,
      );
    });
  }

  QueryBuilder<CaseGenerationCacheEntity, CaseGenerationCacheEntity,
      QAfterFilterCondition> macIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'mac',
        0,
        false,
        999999,
        true,
      );
    });
  }

  QueryBuilder<CaseGenerationCacheEntity, CaseGenerationCacheEntity,
      QAfterFilterCondition> macLengthLessThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'mac',
        0,
        true,
        length,
        include,
      );
    });
  }

  QueryBuilder<CaseGenerationCacheEntity, CaseGenerationCacheEntity,
      QAfterFilterCondition> macLengthGreaterThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'mac',
        length,
        include,
        999999,
        true,
      );
    });
  }

  QueryBuilder<CaseGenerationCacheEntity, CaseGenerationCacheEntity,
      QAfterFilterCondition> macLengthBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'mac',
        lower,
        includeLower,
        upper,
        includeUpper,
      );
    });
  }

  QueryBuilder<CaseGenerationCacheEntity, CaseGenerationCacheEntity,
      QAfterFilterCondition> nonceElementEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'nonce',
        value: value,
      ));
    });
  }

  QueryBuilder<CaseGenerationCacheEntity, CaseGenerationCacheEntity,
      QAfterFilterCondition> nonceElementGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'nonce',
        value: value,
      ));
    });
  }

  QueryBuilder<CaseGenerationCacheEntity, CaseGenerationCacheEntity,
      QAfterFilterCondition> nonceElementLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'nonce',
        value: value,
      ));
    });
  }

  QueryBuilder<CaseGenerationCacheEntity, CaseGenerationCacheEntity,
      QAfterFilterCondition> nonceElementBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'nonce',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<CaseGenerationCacheEntity, CaseGenerationCacheEntity,
      QAfterFilterCondition> nonceLengthEqualTo(int length) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'nonce',
        length,
        true,
        length,
        true,
      );
    });
  }

  QueryBuilder<CaseGenerationCacheEntity, CaseGenerationCacheEntity,
      QAfterFilterCondition> nonceIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'nonce',
        0,
        true,
        0,
        true,
      );
    });
  }

  QueryBuilder<CaseGenerationCacheEntity, CaseGenerationCacheEntity,
      QAfterFilterCondition> nonceIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'nonce',
        0,
        false,
        999999,
        true,
      );
    });
  }

  QueryBuilder<CaseGenerationCacheEntity, CaseGenerationCacheEntity,
      QAfterFilterCondition> nonceLengthLessThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'nonce',
        0,
        true,
        length,
        include,
      );
    });
  }

  QueryBuilder<CaseGenerationCacheEntity, CaseGenerationCacheEntity,
      QAfterFilterCondition> nonceLengthGreaterThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'nonce',
        length,
        include,
        999999,
        true,
      );
    });
  }

  QueryBuilder<CaseGenerationCacheEntity, CaseGenerationCacheEntity,
      QAfterFilterCondition> nonceLengthBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'nonce',
        lower,
        includeLower,
        upper,
        includeUpper,
      );
    });
  }
}

extension CaseGenerationCacheEntityQueryObject on QueryBuilder<
    CaseGenerationCacheEntity, CaseGenerationCacheEntity, QFilterCondition> {}

extension CaseGenerationCacheEntityQueryLinks on QueryBuilder<
    CaseGenerationCacheEntity, CaseGenerationCacheEntity, QFilterCondition> {}

extension CaseGenerationCacheEntityQuerySortBy on QueryBuilder<
    CaseGenerationCacheEntity, CaseGenerationCacheEntity, QSortBy> {
  QueryBuilder<CaseGenerationCacheEntity, CaseGenerationCacheEntity,
      QAfterSortBy> sortByFixedKey() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'fixedKey', Sort.asc);
    });
  }

  QueryBuilder<CaseGenerationCacheEntity, CaseGenerationCacheEntity,
      QAfterSortBy> sortByFixedKeyDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'fixedKey', Sort.desc);
    });
  }

  QueryBuilder<CaseGenerationCacheEntity, CaseGenerationCacheEntity,
      QAfterSortBy> sortByKeyVersion() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'keyVersion', Sort.asc);
    });
  }

  QueryBuilder<CaseGenerationCacheEntity, CaseGenerationCacheEntity,
      QAfterSortBy> sortByKeyVersionDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'keyVersion', Sort.desc);
    });
  }
}

extension CaseGenerationCacheEntityQuerySortThenBy on QueryBuilder<
    CaseGenerationCacheEntity, CaseGenerationCacheEntity, QSortThenBy> {
  QueryBuilder<CaseGenerationCacheEntity, CaseGenerationCacheEntity,
      QAfterSortBy> thenByFixedKey() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'fixedKey', Sort.asc);
    });
  }

  QueryBuilder<CaseGenerationCacheEntity, CaseGenerationCacheEntity,
      QAfterSortBy> thenByFixedKeyDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'fixedKey', Sort.desc);
    });
  }

  QueryBuilder<CaseGenerationCacheEntity, CaseGenerationCacheEntity,
      QAfterSortBy> thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<CaseGenerationCacheEntity, CaseGenerationCacheEntity,
      QAfterSortBy> thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<CaseGenerationCacheEntity, CaseGenerationCacheEntity,
      QAfterSortBy> thenByKeyVersion() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'keyVersion', Sort.asc);
    });
  }

  QueryBuilder<CaseGenerationCacheEntity, CaseGenerationCacheEntity,
      QAfterSortBy> thenByKeyVersionDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'keyVersion', Sort.desc);
    });
  }
}

extension CaseGenerationCacheEntityQueryWhereDistinct on QueryBuilder<
    CaseGenerationCacheEntity, CaseGenerationCacheEntity, QDistinct> {
  QueryBuilder<CaseGenerationCacheEntity, CaseGenerationCacheEntity, QDistinct>
      distinctByCipherText() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'cipherText');
    });
  }

  QueryBuilder<CaseGenerationCacheEntity, CaseGenerationCacheEntity, QDistinct>
      distinctByFixedKey({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'fixedKey', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<CaseGenerationCacheEntity, CaseGenerationCacheEntity, QDistinct>
      distinctByKeyVersion() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'keyVersion');
    });
  }

  QueryBuilder<CaseGenerationCacheEntity, CaseGenerationCacheEntity, QDistinct>
      distinctByMac() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'mac');
    });
  }

  QueryBuilder<CaseGenerationCacheEntity, CaseGenerationCacheEntity, QDistinct>
      distinctByNonce() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'nonce');
    });
  }
}

extension CaseGenerationCacheEntityQueryProperty on QueryBuilder<
    CaseGenerationCacheEntity, CaseGenerationCacheEntity, QQueryProperty> {
  QueryBuilder<CaseGenerationCacheEntity, int, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<CaseGenerationCacheEntity, List<int>, QQueryOperations>
      cipherTextProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'cipherText');
    });
  }

  QueryBuilder<CaseGenerationCacheEntity, String, QQueryOperations>
      fixedKeyProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'fixedKey');
    });
  }

  QueryBuilder<CaseGenerationCacheEntity, int, QQueryOperations>
      keyVersionProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'keyVersion');
    });
  }

  QueryBuilder<CaseGenerationCacheEntity, List<int>, QQueryOperations>
      macProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'mac');
    });
  }

  QueryBuilder<CaseGenerationCacheEntity, List<int>, QQueryOperations>
      nonceProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'nonce');
    });
  }
}

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

extension GetResolvedCaseFileEntityCollection on Isar {
  IsarCollection<ResolvedCaseFileEntity> get resolvedCaseFileEntitys =>
      this.collection();
}

const ResolvedCaseFileEntitySchema = CollectionSchema(
  name: r'ResolvedCaseFileEntity',
  id: -1395918415044518837,
  properties: {
    r'caseId': PropertySchema(
      id: 0,
      name: r'caseId',
      type: IsarType.string,
    ),
    r'cipherText': PropertySchema(
      id: 1,
      name: r'cipherText',
      type: IsarType.longList,
    ),
    r'keyVersion': PropertySchema(
      id: 2,
      name: r'keyVersion',
      type: IsarType.long,
    ),
    r'mac': PropertySchema(
      id: 3,
      name: r'mac',
      type: IsarType.longList,
    ),
    r'nonce': PropertySchema(
      id: 4,
      name: r'nonce',
      type: IsarType.longList,
    )
  },
  estimateSize: _resolvedCaseFileEntityEstimateSize,
  serialize: _resolvedCaseFileEntitySerialize,
  deserialize: _resolvedCaseFileEntityDeserialize,
  deserializeProp: _resolvedCaseFileEntityDeserializeProp,
  idName: r'id',
  indexes: {
    r'caseId': IndexSchema(
      id: 7316275356094004476,
      name: r'caseId',
      unique: true,
      replace: true,
      properties: [
        IndexPropertySchema(
          name: r'caseId',
          type: IndexType.hash,
          caseSensitive: true,
        )
      ],
    )
  },
  links: {},
  embeddedSchemas: {},
  getId: _resolvedCaseFileEntityGetId,
  getLinks: _resolvedCaseFileEntityGetLinks,
  attach: _resolvedCaseFileEntityAttach,
  version: '3.4.1',
);

int _resolvedCaseFileEntityEstimateSize(
  ResolvedCaseFileEntity object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  bytesCount += 3 + object.caseId.length * 3;
  bytesCount += 3 + object.cipherText.length * 8;
  bytesCount += 3 + object.mac.length * 8;
  bytesCount += 3 + object.nonce.length * 8;
  return bytesCount;
}

void _resolvedCaseFileEntitySerialize(
  ResolvedCaseFileEntity object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeString(offsets[0], object.caseId);
  writer.writeLongList(offsets[1], object.cipherText);
  writer.writeLong(offsets[2], object.keyVersion);
  writer.writeLongList(offsets[3], object.mac);
  writer.writeLongList(offsets[4], object.nonce);
}

ResolvedCaseFileEntity _resolvedCaseFileEntityDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = ResolvedCaseFileEntity();
  object.caseId = reader.readString(offsets[0]);
  object.cipherText = reader.readLongList(offsets[1]) ?? [];
  object.id = id;
  object.keyVersion = reader.readLong(offsets[2]);
  object.mac = reader.readLongList(offsets[3]) ?? [];
  object.nonce = reader.readLongList(offsets[4]) ?? [];
  return object;
}

P _resolvedCaseFileEntityDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readString(offset)) as P;
    case 1:
      return (reader.readLongList(offset) ?? []) as P;
    case 2:
      return (reader.readLong(offset)) as P;
    case 3:
      return (reader.readLongList(offset) ?? []) as P;
    case 4:
      return (reader.readLongList(offset) ?? []) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

Id _resolvedCaseFileEntityGetId(ResolvedCaseFileEntity object) {
  return object.id;
}

List<IsarLinkBase<dynamic>> _resolvedCaseFileEntityGetLinks(
    ResolvedCaseFileEntity object) {
  return [];
}

void _resolvedCaseFileEntityAttach(
    IsarCollection<dynamic> col, Id id, ResolvedCaseFileEntity object) {
  object.id = id;
}

extension ResolvedCaseFileEntityByIndex
    on IsarCollection<ResolvedCaseFileEntity> {
  Future<ResolvedCaseFileEntity?> getByCaseId(String caseId) {
    return getByIndex(r'caseId', [caseId]);
  }

  ResolvedCaseFileEntity? getByCaseIdSync(String caseId) {
    return getByIndexSync(r'caseId', [caseId]);
  }

  Future<bool> deleteByCaseId(String caseId) {
    return deleteByIndex(r'caseId', [caseId]);
  }

  bool deleteByCaseIdSync(String caseId) {
    return deleteByIndexSync(r'caseId', [caseId]);
  }

  Future<List<ResolvedCaseFileEntity?>> getAllByCaseId(
      List<String> caseIdValues) {
    final values = caseIdValues.map((e) => [e]).toList();
    return getAllByIndex(r'caseId', values);
  }

  List<ResolvedCaseFileEntity?> getAllByCaseIdSync(List<String> caseIdValues) {
    final values = caseIdValues.map((e) => [e]).toList();
    return getAllByIndexSync(r'caseId', values);
  }

  Future<int> deleteAllByCaseId(List<String> caseIdValues) {
    final values = caseIdValues.map((e) => [e]).toList();
    return deleteAllByIndex(r'caseId', values);
  }

  int deleteAllByCaseIdSync(List<String> caseIdValues) {
    final values = caseIdValues.map((e) => [e]).toList();
    return deleteAllByIndexSync(r'caseId', values);
  }

  Future<Id> putByCaseId(ResolvedCaseFileEntity object) {
    return putByIndex(r'caseId', object);
  }

  Id putByCaseIdSync(ResolvedCaseFileEntity object, {bool saveLinks = true}) {
    return putByIndexSync(r'caseId', object, saveLinks: saveLinks);
  }

  Future<List<Id>> putAllByCaseId(List<ResolvedCaseFileEntity> objects) {
    return putAllByIndex(r'caseId', objects);
  }

  List<Id> putAllByCaseIdSync(List<ResolvedCaseFileEntity> objects,
      {bool saveLinks = true}) {
    return putAllByIndexSync(r'caseId', objects, saveLinks: saveLinks);
  }
}

extension ResolvedCaseFileEntityQueryWhereSort
    on QueryBuilder<ResolvedCaseFileEntity, ResolvedCaseFileEntity, QWhere> {
  QueryBuilder<ResolvedCaseFileEntity, ResolvedCaseFileEntity, QAfterWhere>
      anyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }
}

extension ResolvedCaseFileEntityQueryWhere on QueryBuilder<
    ResolvedCaseFileEntity, ResolvedCaseFileEntity, QWhereClause> {
  QueryBuilder<ResolvedCaseFileEntity, ResolvedCaseFileEntity,
      QAfterWhereClause> idEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: id,
        upper: id,
      ));
    });
  }

  QueryBuilder<ResolvedCaseFileEntity, ResolvedCaseFileEntity,
      QAfterWhereClause> idNotEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(
              IdWhereClause.lessThan(upper: id, includeUpper: false),
            )
            .addWhereClause(
              IdWhereClause.greaterThan(lower: id, includeLower: false),
            );
      } else {
        return query
            .addWhereClause(
              IdWhereClause.greaterThan(lower: id, includeLower: false),
            )
            .addWhereClause(
              IdWhereClause.lessThan(upper: id, includeUpper: false),
            );
      }
    });
  }

  QueryBuilder<ResolvedCaseFileEntity, ResolvedCaseFileEntity,
      QAfterWhereClause> idGreaterThan(Id id, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: id, includeLower: include),
      );
    });
  }

  QueryBuilder<ResolvedCaseFileEntity, ResolvedCaseFileEntity,
      QAfterWhereClause> idLessThan(Id id, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: id, includeUpper: include),
      );
    });
  }

  QueryBuilder<ResolvedCaseFileEntity, ResolvedCaseFileEntity,
      QAfterWhereClause> idBetween(
    Id lowerId,
    Id upperId, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: lowerId,
        includeLower: includeLower,
        upper: upperId,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<ResolvedCaseFileEntity, ResolvedCaseFileEntity,
      QAfterWhereClause> caseIdEqualTo(String caseId) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.equalTo(
        indexName: r'caseId',
        value: [caseId],
      ));
    });
  }

  QueryBuilder<ResolvedCaseFileEntity, ResolvedCaseFileEntity,
      QAfterWhereClause> caseIdNotEqualTo(String caseId) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'caseId',
              lower: [],
              upper: [caseId],
              includeUpper: false,
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'caseId',
              lower: [caseId],
              includeLower: false,
              upper: [],
            ));
      } else {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'caseId',
              lower: [caseId],
              includeLower: false,
              upper: [],
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'caseId',
              lower: [],
              upper: [caseId],
              includeUpper: false,
            ));
      }
    });
  }
}

extension ResolvedCaseFileEntityQueryFilter on QueryBuilder<
    ResolvedCaseFileEntity, ResolvedCaseFileEntity, QFilterCondition> {
  QueryBuilder<ResolvedCaseFileEntity, ResolvedCaseFileEntity,
      QAfterFilterCondition> caseIdEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'caseId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ResolvedCaseFileEntity, ResolvedCaseFileEntity,
      QAfterFilterCondition> caseIdGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'caseId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ResolvedCaseFileEntity, ResolvedCaseFileEntity,
      QAfterFilterCondition> caseIdLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'caseId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ResolvedCaseFileEntity, ResolvedCaseFileEntity,
      QAfterFilterCondition> caseIdBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'caseId',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ResolvedCaseFileEntity, ResolvedCaseFileEntity,
      QAfterFilterCondition> caseIdStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'caseId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ResolvedCaseFileEntity, ResolvedCaseFileEntity,
      QAfterFilterCondition> caseIdEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'caseId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ResolvedCaseFileEntity, ResolvedCaseFileEntity,
          QAfterFilterCondition>
      caseIdContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'caseId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ResolvedCaseFileEntity, ResolvedCaseFileEntity,
          QAfterFilterCondition>
      caseIdMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'caseId',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ResolvedCaseFileEntity, ResolvedCaseFileEntity,
      QAfterFilterCondition> caseIdIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'caseId',
        value: '',
      ));
    });
  }

  QueryBuilder<ResolvedCaseFileEntity, ResolvedCaseFileEntity,
      QAfterFilterCondition> caseIdIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'caseId',
        value: '',
      ));
    });
  }

  QueryBuilder<ResolvedCaseFileEntity, ResolvedCaseFileEntity,
      QAfterFilterCondition> cipherTextElementEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'cipherText',
        value: value,
      ));
    });
  }

  QueryBuilder<ResolvedCaseFileEntity, ResolvedCaseFileEntity,
      QAfterFilterCondition> cipherTextElementGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'cipherText',
        value: value,
      ));
    });
  }

  QueryBuilder<ResolvedCaseFileEntity, ResolvedCaseFileEntity,
      QAfterFilterCondition> cipherTextElementLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'cipherText',
        value: value,
      ));
    });
  }

  QueryBuilder<ResolvedCaseFileEntity, ResolvedCaseFileEntity,
      QAfterFilterCondition> cipherTextElementBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'cipherText',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<ResolvedCaseFileEntity, ResolvedCaseFileEntity,
      QAfterFilterCondition> cipherTextLengthEqualTo(int length) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'cipherText',
        length,
        true,
        length,
        true,
      );
    });
  }

  QueryBuilder<ResolvedCaseFileEntity, ResolvedCaseFileEntity,
      QAfterFilterCondition> cipherTextIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'cipherText',
        0,
        true,
        0,
        true,
      );
    });
  }

  QueryBuilder<ResolvedCaseFileEntity, ResolvedCaseFileEntity,
      QAfterFilterCondition> cipherTextIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'cipherText',
        0,
        false,
        999999,
        true,
      );
    });
  }

  QueryBuilder<ResolvedCaseFileEntity, ResolvedCaseFileEntity,
      QAfterFilterCondition> cipherTextLengthLessThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'cipherText',
        0,
        true,
        length,
        include,
      );
    });
  }

  QueryBuilder<ResolvedCaseFileEntity, ResolvedCaseFileEntity,
      QAfterFilterCondition> cipherTextLengthGreaterThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'cipherText',
        length,
        include,
        999999,
        true,
      );
    });
  }

  QueryBuilder<ResolvedCaseFileEntity, ResolvedCaseFileEntity,
      QAfterFilterCondition> cipherTextLengthBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'cipherText',
        lower,
        includeLower,
        upper,
        includeUpper,
      );
    });
  }

  QueryBuilder<ResolvedCaseFileEntity, ResolvedCaseFileEntity,
      QAfterFilterCondition> idEqualTo(Id value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<ResolvedCaseFileEntity, ResolvedCaseFileEntity,
      QAfterFilterCondition> idGreaterThan(
    Id value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<ResolvedCaseFileEntity, ResolvedCaseFileEntity,
      QAfterFilterCondition> idLessThan(
    Id value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<ResolvedCaseFileEntity, ResolvedCaseFileEntity,
      QAfterFilterCondition> idBetween(
    Id lower,
    Id upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'id',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<ResolvedCaseFileEntity, ResolvedCaseFileEntity,
      QAfterFilterCondition> keyVersionEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'keyVersion',
        value: value,
      ));
    });
  }

  QueryBuilder<ResolvedCaseFileEntity, ResolvedCaseFileEntity,
      QAfterFilterCondition> keyVersionGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'keyVersion',
        value: value,
      ));
    });
  }

  QueryBuilder<ResolvedCaseFileEntity, ResolvedCaseFileEntity,
      QAfterFilterCondition> keyVersionLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'keyVersion',
        value: value,
      ));
    });
  }

  QueryBuilder<ResolvedCaseFileEntity, ResolvedCaseFileEntity,
      QAfterFilterCondition> keyVersionBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'keyVersion',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<ResolvedCaseFileEntity, ResolvedCaseFileEntity,
      QAfterFilterCondition> macElementEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'mac',
        value: value,
      ));
    });
  }

  QueryBuilder<ResolvedCaseFileEntity, ResolvedCaseFileEntity,
      QAfterFilterCondition> macElementGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'mac',
        value: value,
      ));
    });
  }

  QueryBuilder<ResolvedCaseFileEntity, ResolvedCaseFileEntity,
      QAfterFilterCondition> macElementLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'mac',
        value: value,
      ));
    });
  }

  QueryBuilder<ResolvedCaseFileEntity, ResolvedCaseFileEntity,
      QAfterFilterCondition> macElementBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'mac',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<ResolvedCaseFileEntity, ResolvedCaseFileEntity,
      QAfterFilterCondition> macLengthEqualTo(int length) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'mac',
        length,
        true,
        length,
        true,
      );
    });
  }

  QueryBuilder<ResolvedCaseFileEntity, ResolvedCaseFileEntity,
      QAfterFilterCondition> macIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'mac',
        0,
        true,
        0,
        true,
      );
    });
  }

  QueryBuilder<ResolvedCaseFileEntity, ResolvedCaseFileEntity,
      QAfterFilterCondition> macIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'mac',
        0,
        false,
        999999,
        true,
      );
    });
  }

  QueryBuilder<ResolvedCaseFileEntity, ResolvedCaseFileEntity,
      QAfterFilterCondition> macLengthLessThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'mac',
        0,
        true,
        length,
        include,
      );
    });
  }

  QueryBuilder<ResolvedCaseFileEntity, ResolvedCaseFileEntity,
      QAfterFilterCondition> macLengthGreaterThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'mac',
        length,
        include,
        999999,
        true,
      );
    });
  }

  QueryBuilder<ResolvedCaseFileEntity, ResolvedCaseFileEntity,
      QAfterFilterCondition> macLengthBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'mac',
        lower,
        includeLower,
        upper,
        includeUpper,
      );
    });
  }

  QueryBuilder<ResolvedCaseFileEntity, ResolvedCaseFileEntity,
      QAfterFilterCondition> nonceElementEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'nonce',
        value: value,
      ));
    });
  }

  QueryBuilder<ResolvedCaseFileEntity, ResolvedCaseFileEntity,
      QAfterFilterCondition> nonceElementGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'nonce',
        value: value,
      ));
    });
  }

  QueryBuilder<ResolvedCaseFileEntity, ResolvedCaseFileEntity,
      QAfterFilterCondition> nonceElementLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'nonce',
        value: value,
      ));
    });
  }

  QueryBuilder<ResolvedCaseFileEntity, ResolvedCaseFileEntity,
      QAfterFilterCondition> nonceElementBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'nonce',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<ResolvedCaseFileEntity, ResolvedCaseFileEntity,
      QAfterFilterCondition> nonceLengthEqualTo(int length) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'nonce',
        length,
        true,
        length,
        true,
      );
    });
  }

  QueryBuilder<ResolvedCaseFileEntity, ResolvedCaseFileEntity,
      QAfterFilterCondition> nonceIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'nonce',
        0,
        true,
        0,
        true,
      );
    });
  }

  QueryBuilder<ResolvedCaseFileEntity, ResolvedCaseFileEntity,
      QAfterFilterCondition> nonceIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'nonce',
        0,
        false,
        999999,
        true,
      );
    });
  }

  QueryBuilder<ResolvedCaseFileEntity, ResolvedCaseFileEntity,
      QAfterFilterCondition> nonceLengthLessThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'nonce',
        0,
        true,
        length,
        include,
      );
    });
  }

  QueryBuilder<ResolvedCaseFileEntity, ResolvedCaseFileEntity,
      QAfterFilterCondition> nonceLengthGreaterThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'nonce',
        length,
        include,
        999999,
        true,
      );
    });
  }

  QueryBuilder<ResolvedCaseFileEntity, ResolvedCaseFileEntity,
      QAfterFilterCondition> nonceLengthBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'nonce',
        lower,
        includeLower,
        upper,
        includeUpper,
      );
    });
  }
}

extension ResolvedCaseFileEntityQueryObject on QueryBuilder<
    ResolvedCaseFileEntity, ResolvedCaseFileEntity, QFilterCondition> {}

extension ResolvedCaseFileEntityQueryLinks on QueryBuilder<
    ResolvedCaseFileEntity, ResolvedCaseFileEntity, QFilterCondition> {}

extension ResolvedCaseFileEntityQuerySortBy
    on QueryBuilder<ResolvedCaseFileEntity, ResolvedCaseFileEntity, QSortBy> {
  QueryBuilder<ResolvedCaseFileEntity, ResolvedCaseFileEntity, QAfterSortBy>
      sortByCaseId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'caseId', Sort.asc);
    });
  }

  QueryBuilder<ResolvedCaseFileEntity, ResolvedCaseFileEntity, QAfterSortBy>
      sortByCaseIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'caseId', Sort.desc);
    });
  }

  QueryBuilder<ResolvedCaseFileEntity, ResolvedCaseFileEntity, QAfterSortBy>
      sortByKeyVersion() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'keyVersion', Sort.asc);
    });
  }

  QueryBuilder<ResolvedCaseFileEntity, ResolvedCaseFileEntity, QAfterSortBy>
      sortByKeyVersionDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'keyVersion', Sort.desc);
    });
  }
}

extension ResolvedCaseFileEntityQuerySortThenBy on QueryBuilder<
    ResolvedCaseFileEntity, ResolvedCaseFileEntity, QSortThenBy> {
  QueryBuilder<ResolvedCaseFileEntity, ResolvedCaseFileEntity, QAfterSortBy>
      thenByCaseId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'caseId', Sort.asc);
    });
  }

  QueryBuilder<ResolvedCaseFileEntity, ResolvedCaseFileEntity, QAfterSortBy>
      thenByCaseIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'caseId', Sort.desc);
    });
  }

  QueryBuilder<ResolvedCaseFileEntity, ResolvedCaseFileEntity, QAfterSortBy>
      thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<ResolvedCaseFileEntity, ResolvedCaseFileEntity, QAfterSortBy>
      thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<ResolvedCaseFileEntity, ResolvedCaseFileEntity, QAfterSortBy>
      thenByKeyVersion() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'keyVersion', Sort.asc);
    });
  }

  QueryBuilder<ResolvedCaseFileEntity, ResolvedCaseFileEntity, QAfterSortBy>
      thenByKeyVersionDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'keyVersion', Sort.desc);
    });
  }
}

extension ResolvedCaseFileEntityQueryWhereDistinct
    on QueryBuilder<ResolvedCaseFileEntity, ResolvedCaseFileEntity, QDistinct> {
  QueryBuilder<ResolvedCaseFileEntity, ResolvedCaseFileEntity, QDistinct>
      distinctByCaseId({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'caseId', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<ResolvedCaseFileEntity, ResolvedCaseFileEntity, QDistinct>
      distinctByCipherText() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'cipherText');
    });
  }

  QueryBuilder<ResolvedCaseFileEntity, ResolvedCaseFileEntity, QDistinct>
      distinctByKeyVersion() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'keyVersion');
    });
  }

  QueryBuilder<ResolvedCaseFileEntity, ResolvedCaseFileEntity, QDistinct>
      distinctByMac() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'mac');
    });
  }

  QueryBuilder<ResolvedCaseFileEntity, ResolvedCaseFileEntity, QDistinct>
      distinctByNonce() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'nonce');
    });
  }
}

extension ResolvedCaseFileEntityQueryProperty on QueryBuilder<
    ResolvedCaseFileEntity, ResolvedCaseFileEntity, QQueryProperty> {
  QueryBuilder<ResolvedCaseFileEntity, int, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<ResolvedCaseFileEntity, String, QQueryOperations>
      caseIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'caseId');
    });
  }

  QueryBuilder<ResolvedCaseFileEntity, List<int>, QQueryOperations>
      cipherTextProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'cipherText');
    });
  }

  QueryBuilder<ResolvedCaseFileEntity, int, QQueryOperations>
      keyVersionProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'keyVersion');
    });
  }

  QueryBuilder<ResolvedCaseFileEntity, List<int>, QQueryOperations>
      macProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'mac');
    });
  }

  QueryBuilder<ResolvedCaseFileEntity, List<int>, QQueryOperations>
      nonceProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'nonce');
    });
  }
}

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

extension GetClosedCaseMetadataEntityCollection on Isar {
  IsarCollection<ClosedCaseMetadataEntity> get closedCaseMetadataEntitys =>
      this.collection();
}

const ClosedCaseMetadataEntitySchema = CollectionSchema(
  name: r'ClosedCaseMetadataEntity',
  id: 4599897868443411559,
  properties: {
    r'category': PropertySchema(
      id: 0,
      name: r'category',
      type: IsarType.string,
    ),
    r'closedAt': PropertySchema(
      id: 1,
      name: r'closedAt',
      type: IsarType.dateTime,
    ),
    r'closureKind': PropertySchema(
      id: 2,
      name: r'closureKind',
      type: IsarType.string,
    ),
    r'difficulty': PropertySchema(
      id: 3,
      name: r'difficulty',
      type: IsarType.long,
    ),
    r'source': PropertySchema(
      id: 4,
      name: r'source',
      type: IsarType.string,
    )
  },
  estimateSize: _closedCaseMetadataEntityEstimateSize,
  serialize: _closedCaseMetadataEntitySerialize,
  deserialize: _closedCaseMetadataEntityDeserialize,
  deserializeProp: _closedCaseMetadataEntityDeserializeProp,
  idName: r'id',
  indexes: {
    r'closedAt': IndexSchema(
      id: 3747962764416151616,
      name: r'closedAt',
      unique: false,
      replace: false,
      properties: [
        IndexPropertySchema(
          name: r'closedAt',
          type: IndexType.value,
          caseSensitive: false,
        )
      ],
    )
  },
  links: {},
  embeddedSchemas: {},
  getId: _closedCaseMetadataEntityGetId,
  getLinks: _closedCaseMetadataEntityGetLinks,
  attach: _closedCaseMetadataEntityAttach,
  version: '3.4.1',
);

int _closedCaseMetadataEntityEstimateSize(
  ClosedCaseMetadataEntity object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  bytesCount += 3 + object.category.length * 3;
  bytesCount += 3 + object.closureKind.length * 3;
  bytesCount += 3 + object.source.length * 3;
  return bytesCount;
}

void _closedCaseMetadataEntitySerialize(
  ClosedCaseMetadataEntity object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeString(offsets[0], object.category);
  writer.writeDateTime(offsets[1], object.closedAt);
  writer.writeString(offsets[2], object.closureKind);
  writer.writeLong(offsets[3], object.difficulty);
  writer.writeString(offsets[4], object.source);
}

ClosedCaseMetadataEntity _closedCaseMetadataEntityDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = ClosedCaseMetadataEntity();
  object.category = reader.readString(offsets[0]);
  object.closedAt = reader.readDateTime(offsets[1]);
  object.closureKind = reader.readString(offsets[2]);
  object.difficulty = reader.readLong(offsets[3]);
  object.id = id;
  object.source = reader.readString(offsets[4]);
  return object;
}

P _closedCaseMetadataEntityDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readString(offset)) as P;
    case 1:
      return (reader.readDateTime(offset)) as P;
    case 2:
      return (reader.readString(offset)) as P;
    case 3:
      return (reader.readLong(offset)) as P;
    case 4:
      return (reader.readString(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

Id _closedCaseMetadataEntityGetId(ClosedCaseMetadataEntity object) {
  return object.id;
}

List<IsarLinkBase<dynamic>> _closedCaseMetadataEntityGetLinks(
    ClosedCaseMetadataEntity object) {
  return [];
}

void _closedCaseMetadataEntityAttach(
    IsarCollection<dynamic> col, Id id, ClosedCaseMetadataEntity object) {
  object.id = id;
}

extension ClosedCaseMetadataEntityQueryWhereSort on QueryBuilder<
    ClosedCaseMetadataEntity, ClosedCaseMetadataEntity, QWhere> {
  QueryBuilder<ClosedCaseMetadataEntity, ClosedCaseMetadataEntity, QAfterWhere>
      anyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }

  QueryBuilder<ClosedCaseMetadataEntity, ClosedCaseMetadataEntity, QAfterWhere>
      anyClosedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        const IndexWhereClause.any(indexName: r'closedAt'),
      );
    });
  }
}

extension ClosedCaseMetadataEntityQueryWhere on QueryBuilder<
    ClosedCaseMetadataEntity, ClosedCaseMetadataEntity, QWhereClause> {
  QueryBuilder<ClosedCaseMetadataEntity, ClosedCaseMetadataEntity,
      QAfterWhereClause> idEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: id,
        upper: id,
      ));
    });
  }

  QueryBuilder<ClosedCaseMetadataEntity, ClosedCaseMetadataEntity,
      QAfterWhereClause> idNotEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(
              IdWhereClause.lessThan(upper: id, includeUpper: false),
            )
            .addWhereClause(
              IdWhereClause.greaterThan(lower: id, includeLower: false),
            );
      } else {
        return query
            .addWhereClause(
              IdWhereClause.greaterThan(lower: id, includeLower: false),
            )
            .addWhereClause(
              IdWhereClause.lessThan(upper: id, includeUpper: false),
            );
      }
    });
  }

  QueryBuilder<ClosedCaseMetadataEntity, ClosedCaseMetadataEntity,
      QAfterWhereClause> idGreaterThan(Id id, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: id, includeLower: include),
      );
    });
  }

  QueryBuilder<ClosedCaseMetadataEntity, ClosedCaseMetadataEntity,
      QAfterWhereClause> idLessThan(Id id, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: id, includeUpper: include),
      );
    });
  }

  QueryBuilder<ClosedCaseMetadataEntity, ClosedCaseMetadataEntity,
      QAfterWhereClause> idBetween(
    Id lowerId,
    Id upperId, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: lowerId,
        includeLower: includeLower,
        upper: upperId,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<ClosedCaseMetadataEntity, ClosedCaseMetadataEntity,
      QAfterWhereClause> closedAtEqualTo(DateTime closedAt) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.equalTo(
        indexName: r'closedAt',
        value: [closedAt],
      ));
    });
  }

  QueryBuilder<ClosedCaseMetadataEntity, ClosedCaseMetadataEntity,
      QAfterWhereClause> closedAtNotEqualTo(DateTime closedAt) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'closedAt',
              lower: [],
              upper: [closedAt],
              includeUpper: false,
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'closedAt',
              lower: [closedAt],
              includeLower: false,
              upper: [],
            ));
      } else {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'closedAt',
              lower: [closedAt],
              includeLower: false,
              upper: [],
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'closedAt',
              lower: [],
              upper: [closedAt],
              includeUpper: false,
            ));
      }
    });
  }

  QueryBuilder<ClosedCaseMetadataEntity, ClosedCaseMetadataEntity,
      QAfterWhereClause> closedAtGreaterThan(
    DateTime closedAt, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.between(
        indexName: r'closedAt',
        lower: [closedAt],
        includeLower: include,
        upper: [],
      ));
    });
  }

  QueryBuilder<ClosedCaseMetadataEntity, ClosedCaseMetadataEntity,
      QAfterWhereClause> closedAtLessThan(
    DateTime closedAt, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.between(
        indexName: r'closedAt',
        lower: [],
        upper: [closedAt],
        includeUpper: include,
      ));
    });
  }

  QueryBuilder<ClosedCaseMetadataEntity, ClosedCaseMetadataEntity,
      QAfterWhereClause> closedAtBetween(
    DateTime lowerClosedAt,
    DateTime upperClosedAt, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.between(
        indexName: r'closedAt',
        lower: [lowerClosedAt],
        includeLower: includeLower,
        upper: [upperClosedAt],
        includeUpper: includeUpper,
      ));
    });
  }
}

extension ClosedCaseMetadataEntityQueryFilter on QueryBuilder<
    ClosedCaseMetadataEntity, ClosedCaseMetadataEntity, QFilterCondition> {
  QueryBuilder<ClosedCaseMetadataEntity, ClosedCaseMetadataEntity,
      QAfterFilterCondition> categoryEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'category',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ClosedCaseMetadataEntity, ClosedCaseMetadataEntity,
      QAfterFilterCondition> categoryGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'category',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ClosedCaseMetadataEntity, ClosedCaseMetadataEntity,
      QAfterFilterCondition> categoryLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'category',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ClosedCaseMetadataEntity, ClosedCaseMetadataEntity,
      QAfterFilterCondition> categoryBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'category',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ClosedCaseMetadataEntity, ClosedCaseMetadataEntity,
      QAfterFilterCondition> categoryStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'category',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ClosedCaseMetadataEntity, ClosedCaseMetadataEntity,
      QAfterFilterCondition> categoryEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'category',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ClosedCaseMetadataEntity, ClosedCaseMetadataEntity,
          QAfterFilterCondition>
      categoryContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'category',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ClosedCaseMetadataEntity, ClosedCaseMetadataEntity,
          QAfterFilterCondition>
      categoryMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'category',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ClosedCaseMetadataEntity, ClosedCaseMetadataEntity,
      QAfterFilterCondition> categoryIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'category',
        value: '',
      ));
    });
  }

  QueryBuilder<ClosedCaseMetadataEntity, ClosedCaseMetadataEntity,
      QAfterFilterCondition> categoryIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'category',
        value: '',
      ));
    });
  }

  QueryBuilder<ClosedCaseMetadataEntity, ClosedCaseMetadataEntity,
      QAfterFilterCondition> closedAtEqualTo(DateTime value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'closedAt',
        value: value,
      ));
    });
  }

  QueryBuilder<ClosedCaseMetadataEntity, ClosedCaseMetadataEntity,
      QAfterFilterCondition> closedAtGreaterThan(
    DateTime value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'closedAt',
        value: value,
      ));
    });
  }

  QueryBuilder<ClosedCaseMetadataEntity, ClosedCaseMetadataEntity,
      QAfterFilterCondition> closedAtLessThan(
    DateTime value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'closedAt',
        value: value,
      ));
    });
  }

  QueryBuilder<ClosedCaseMetadataEntity, ClosedCaseMetadataEntity,
      QAfterFilterCondition> closedAtBetween(
    DateTime lower,
    DateTime upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'closedAt',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<ClosedCaseMetadataEntity, ClosedCaseMetadataEntity,
      QAfterFilterCondition> closureKindEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'closureKind',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ClosedCaseMetadataEntity, ClosedCaseMetadataEntity,
      QAfterFilterCondition> closureKindGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'closureKind',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ClosedCaseMetadataEntity, ClosedCaseMetadataEntity,
      QAfterFilterCondition> closureKindLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'closureKind',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ClosedCaseMetadataEntity, ClosedCaseMetadataEntity,
      QAfterFilterCondition> closureKindBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'closureKind',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ClosedCaseMetadataEntity, ClosedCaseMetadataEntity,
      QAfterFilterCondition> closureKindStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'closureKind',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ClosedCaseMetadataEntity, ClosedCaseMetadataEntity,
      QAfterFilterCondition> closureKindEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'closureKind',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ClosedCaseMetadataEntity, ClosedCaseMetadataEntity,
          QAfterFilterCondition>
      closureKindContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'closureKind',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ClosedCaseMetadataEntity, ClosedCaseMetadataEntity,
          QAfterFilterCondition>
      closureKindMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'closureKind',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ClosedCaseMetadataEntity, ClosedCaseMetadataEntity,
      QAfterFilterCondition> closureKindIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'closureKind',
        value: '',
      ));
    });
  }

  QueryBuilder<ClosedCaseMetadataEntity, ClosedCaseMetadataEntity,
      QAfterFilterCondition> closureKindIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'closureKind',
        value: '',
      ));
    });
  }

  QueryBuilder<ClosedCaseMetadataEntity, ClosedCaseMetadataEntity,
      QAfterFilterCondition> difficultyEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'difficulty',
        value: value,
      ));
    });
  }

  QueryBuilder<ClosedCaseMetadataEntity, ClosedCaseMetadataEntity,
      QAfterFilterCondition> difficultyGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'difficulty',
        value: value,
      ));
    });
  }

  QueryBuilder<ClosedCaseMetadataEntity, ClosedCaseMetadataEntity,
      QAfterFilterCondition> difficultyLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'difficulty',
        value: value,
      ));
    });
  }

  QueryBuilder<ClosedCaseMetadataEntity, ClosedCaseMetadataEntity,
      QAfterFilterCondition> difficultyBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'difficulty',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<ClosedCaseMetadataEntity, ClosedCaseMetadataEntity,
      QAfterFilterCondition> idEqualTo(Id value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<ClosedCaseMetadataEntity, ClosedCaseMetadataEntity,
      QAfterFilterCondition> idGreaterThan(
    Id value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<ClosedCaseMetadataEntity, ClosedCaseMetadataEntity,
      QAfterFilterCondition> idLessThan(
    Id value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<ClosedCaseMetadataEntity, ClosedCaseMetadataEntity,
      QAfterFilterCondition> idBetween(
    Id lower,
    Id upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'id',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<ClosedCaseMetadataEntity, ClosedCaseMetadataEntity,
      QAfterFilterCondition> sourceEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'source',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ClosedCaseMetadataEntity, ClosedCaseMetadataEntity,
      QAfterFilterCondition> sourceGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'source',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ClosedCaseMetadataEntity, ClosedCaseMetadataEntity,
      QAfterFilterCondition> sourceLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'source',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ClosedCaseMetadataEntity, ClosedCaseMetadataEntity,
      QAfterFilterCondition> sourceBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'source',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ClosedCaseMetadataEntity, ClosedCaseMetadataEntity,
      QAfterFilterCondition> sourceStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'source',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ClosedCaseMetadataEntity, ClosedCaseMetadataEntity,
      QAfterFilterCondition> sourceEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'source',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ClosedCaseMetadataEntity, ClosedCaseMetadataEntity,
          QAfterFilterCondition>
      sourceContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'source',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ClosedCaseMetadataEntity, ClosedCaseMetadataEntity,
          QAfterFilterCondition>
      sourceMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'source',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ClosedCaseMetadataEntity, ClosedCaseMetadataEntity,
      QAfterFilterCondition> sourceIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'source',
        value: '',
      ));
    });
  }

  QueryBuilder<ClosedCaseMetadataEntity, ClosedCaseMetadataEntity,
      QAfterFilterCondition> sourceIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'source',
        value: '',
      ));
    });
  }
}

extension ClosedCaseMetadataEntityQueryObject on QueryBuilder<
    ClosedCaseMetadataEntity, ClosedCaseMetadataEntity, QFilterCondition> {}

extension ClosedCaseMetadataEntityQueryLinks on QueryBuilder<
    ClosedCaseMetadataEntity, ClosedCaseMetadataEntity, QFilterCondition> {}

extension ClosedCaseMetadataEntityQuerySortBy on QueryBuilder<
    ClosedCaseMetadataEntity, ClosedCaseMetadataEntity, QSortBy> {
  QueryBuilder<ClosedCaseMetadataEntity, ClosedCaseMetadataEntity, QAfterSortBy>
      sortByCategory() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'category', Sort.asc);
    });
  }

  QueryBuilder<ClosedCaseMetadataEntity, ClosedCaseMetadataEntity, QAfterSortBy>
      sortByCategoryDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'category', Sort.desc);
    });
  }

  QueryBuilder<ClosedCaseMetadataEntity, ClosedCaseMetadataEntity, QAfterSortBy>
      sortByClosedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'closedAt', Sort.asc);
    });
  }

  QueryBuilder<ClosedCaseMetadataEntity, ClosedCaseMetadataEntity, QAfterSortBy>
      sortByClosedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'closedAt', Sort.desc);
    });
  }

  QueryBuilder<ClosedCaseMetadataEntity, ClosedCaseMetadataEntity, QAfterSortBy>
      sortByClosureKind() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'closureKind', Sort.asc);
    });
  }

  QueryBuilder<ClosedCaseMetadataEntity, ClosedCaseMetadataEntity, QAfterSortBy>
      sortByClosureKindDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'closureKind', Sort.desc);
    });
  }

  QueryBuilder<ClosedCaseMetadataEntity, ClosedCaseMetadataEntity, QAfterSortBy>
      sortByDifficulty() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'difficulty', Sort.asc);
    });
  }

  QueryBuilder<ClosedCaseMetadataEntity, ClosedCaseMetadataEntity, QAfterSortBy>
      sortByDifficultyDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'difficulty', Sort.desc);
    });
  }

  QueryBuilder<ClosedCaseMetadataEntity, ClosedCaseMetadataEntity, QAfterSortBy>
      sortBySource() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'source', Sort.asc);
    });
  }

  QueryBuilder<ClosedCaseMetadataEntity, ClosedCaseMetadataEntity, QAfterSortBy>
      sortBySourceDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'source', Sort.desc);
    });
  }
}

extension ClosedCaseMetadataEntityQuerySortThenBy on QueryBuilder<
    ClosedCaseMetadataEntity, ClosedCaseMetadataEntity, QSortThenBy> {
  QueryBuilder<ClosedCaseMetadataEntity, ClosedCaseMetadataEntity, QAfterSortBy>
      thenByCategory() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'category', Sort.asc);
    });
  }

  QueryBuilder<ClosedCaseMetadataEntity, ClosedCaseMetadataEntity, QAfterSortBy>
      thenByCategoryDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'category', Sort.desc);
    });
  }

  QueryBuilder<ClosedCaseMetadataEntity, ClosedCaseMetadataEntity, QAfterSortBy>
      thenByClosedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'closedAt', Sort.asc);
    });
  }

  QueryBuilder<ClosedCaseMetadataEntity, ClosedCaseMetadataEntity, QAfterSortBy>
      thenByClosedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'closedAt', Sort.desc);
    });
  }

  QueryBuilder<ClosedCaseMetadataEntity, ClosedCaseMetadataEntity, QAfterSortBy>
      thenByClosureKind() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'closureKind', Sort.asc);
    });
  }

  QueryBuilder<ClosedCaseMetadataEntity, ClosedCaseMetadataEntity, QAfterSortBy>
      thenByClosureKindDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'closureKind', Sort.desc);
    });
  }

  QueryBuilder<ClosedCaseMetadataEntity, ClosedCaseMetadataEntity, QAfterSortBy>
      thenByDifficulty() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'difficulty', Sort.asc);
    });
  }

  QueryBuilder<ClosedCaseMetadataEntity, ClosedCaseMetadataEntity, QAfterSortBy>
      thenByDifficultyDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'difficulty', Sort.desc);
    });
  }

  QueryBuilder<ClosedCaseMetadataEntity, ClosedCaseMetadataEntity, QAfterSortBy>
      thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<ClosedCaseMetadataEntity, ClosedCaseMetadataEntity, QAfterSortBy>
      thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<ClosedCaseMetadataEntity, ClosedCaseMetadataEntity, QAfterSortBy>
      thenBySource() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'source', Sort.asc);
    });
  }

  QueryBuilder<ClosedCaseMetadataEntity, ClosedCaseMetadataEntity, QAfterSortBy>
      thenBySourceDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'source', Sort.desc);
    });
  }
}

extension ClosedCaseMetadataEntityQueryWhereDistinct on QueryBuilder<
    ClosedCaseMetadataEntity, ClosedCaseMetadataEntity, QDistinct> {
  QueryBuilder<ClosedCaseMetadataEntity, ClosedCaseMetadataEntity, QDistinct>
      distinctByCategory({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'category', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<ClosedCaseMetadataEntity, ClosedCaseMetadataEntity, QDistinct>
      distinctByClosedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'closedAt');
    });
  }

  QueryBuilder<ClosedCaseMetadataEntity, ClosedCaseMetadataEntity, QDistinct>
      distinctByClosureKind({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'closureKind', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<ClosedCaseMetadataEntity, ClosedCaseMetadataEntity, QDistinct>
      distinctByDifficulty() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'difficulty');
    });
  }

  QueryBuilder<ClosedCaseMetadataEntity, ClosedCaseMetadataEntity, QDistinct>
      distinctBySource({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'source', caseSensitive: caseSensitive);
    });
  }
}

extension ClosedCaseMetadataEntityQueryProperty on QueryBuilder<
    ClosedCaseMetadataEntity, ClosedCaseMetadataEntity, QQueryProperty> {
  QueryBuilder<ClosedCaseMetadataEntity, int, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<ClosedCaseMetadataEntity, String, QQueryOperations>
      categoryProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'category');
    });
  }

  QueryBuilder<ClosedCaseMetadataEntity, DateTime, QQueryOperations>
      closedAtProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'closedAt');
    });
  }

  QueryBuilder<ClosedCaseMetadataEntity, String, QQueryOperations>
      closureKindProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'closureKind');
    });
  }

  QueryBuilder<ClosedCaseMetadataEntity, int, QQueryOperations>
      difficultyProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'difficulty');
    });
  }

  QueryBuilder<ClosedCaseMetadataEntity, String, QQueryOperations>
      sourceProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'source');
    });
  }
}
