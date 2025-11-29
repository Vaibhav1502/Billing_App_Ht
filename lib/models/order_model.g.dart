// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'order_model.dart';

// **************************************************************************
// IsarCollectionGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

extension GetOrderEntryCollection on Isar {
  IsarCollection<OrderEntry> get orderEntrys => this.collection();
}

const OrderEntrySchema = CollectionSchema(
  name: r'OrderEntry',
  id: 3951598301199432680,
  properties: {
    r'items': PropertySchema(
      id: 0,
      name: r'items',
      type: IsarType.string,
    ),
    r'orderDate': PropertySchema(
      id: 1,
      name: r'orderDate',
      type: IsarType.dateTime,
    ),
    r'paymentType': PropertySchema(
      id: 2,
      name: r'paymentType',
      type: IsarType.string,
    ),
    r'tableNumber': PropertySchema(
      id: 3,
      name: r'tableNumber',
      type: IsarType.string,
    ),
    r'totalBill': PropertySchema(
      id: 4,
      name: r'totalBill',
      type: IsarType.double,
    )
  },
  estimateSize: _orderEntryEstimateSize,
  serialize: _orderEntrySerialize,
  deserialize: _orderEntryDeserialize,
  deserializeProp: _orderEntryDeserializeProp,
  idName: r'id',
  indexes: {
    r'tableNumber': IndexSchema(
      id: -3323858932237924188,
      name: r'tableNumber',
      unique: false,
      replace: false,
      properties: [
        IndexPropertySchema(
          name: r'tableNumber',
          type: IndexType.value,
          caseSensitive: true,
        )
      ],
    ),
    r'paymentType': IndexSchema(
      id: -3966929649740911419,
      name: r'paymentType',
      unique: false,
      replace: false,
      properties: [
        IndexPropertySchema(
          name: r'paymentType',
          type: IndexType.hash,
          caseSensitive: true,
        )
      ],
    )
  },
  links: {},
  embeddedSchemas: {},
  getId: _orderEntryGetId,
  getLinks: _orderEntryGetLinks,
  attach: _orderEntryAttach,
  version: '3.1.0+1',
);

int _orderEntryEstimateSize(
  OrderEntry object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  bytesCount += 3 + object.items.length * 3;
  bytesCount += 3 + object.paymentType.length * 3;
  bytesCount += 3 + object.tableNumber.length * 3;
  return bytesCount;
}

void _orderEntrySerialize(
  OrderEntry object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeString(offsets[0], object.items);
  writer.writeDateTime(offsets[1], object.orderDate);
  writer.writeString(offsets[2], object.paymentType);
  writer.writeString(offsets[3], object.tableNumber);
  writer.writeDouble(offsets[4], object.totalBill);
}

OrderEntry _orderEntryDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = OrderEntry();
  object.id = id;
  object.items = reader.readString(offsets[0]);
  object.orderDate = reader.readDateTime(offsets[1]);
  object.paymentType = reader.readString(offsets[2]);
  object.tableNumber = reader.readString(offsets[3]);
  object.totalBill = reader.readDouble(offsets[4]);
  return object;
}

P _orderEntryDeserializeProp<P>(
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
      return (reader.readDouble(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

Id _orderEntryGetId(OrderEntry object) {
  return object.id;
}

List<IsarLinkBase<dynamic>> _orderEntryGetLinks(OrderEntry object) {
  return [];
}

void _orderEntryAttach(IsarCollection<dynamic> col, Id id, OrderEntry object) {
  object.id = id;
}

extension OrderEntryQueryWhereSort
    on QueryBuilder<OrderEntry, OrderEntry, QWhere> {
  QueryBuilder<OrderEntry, OrderEntry, QAfterWhere> anyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }

  QueryBuilder<OrderEntry, OrderEntry, QAfterWhere> anyTableNumber() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        const IndexWhereClause.any(indexName: r'tableNumber'),
      );
    });
  }
}

extension OrderEntryQueryWhere
    on QueryBuilder<OrderEntry, OrderEntry, QWhereClause> {
  QueryBuilder<OrderEntry, OrderEntry, QAfterWhereClause> idEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: id,
        upper: id,
      ));
    });
  }

  QueryBuilder<OrderEntry, OrderEntry, QAfterWhereClause> idNotEqualTo(Id id) {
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

  QueryBuilder<OrderEntry, OrderEntry, QAfterWhereClause> idGreaterThan(Id id,
      {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: id, includeLower: include),
      );
    });
  }

  QueryBuilder<OrderEntry, OrderEntry, QAfterWhereClause> idLessThan(Id id,
      {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: id, includeUpper: include),
      );
    });
  }

  QueryBuilder<OrderEntry, OrderEntry, QAfterWhereClause> idBetween(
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

  QueryBuilder<OrderEntry, OrderEntry, QAfterWhereClause> tableNumberEqualTo(
      String tableNumber) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.equalTo(
        indexName: r'tableNumber',
        value: [tableNumber],
      ));
    });
  }

  QueryBuilder<OrderEntry, OrderEntry, QAfterWhereClause> tableNumberNotEqualTo(
      String tableNumber) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'tableNumber',
              lower: [],
              upper: [tableNumber],
              includeUpper: false,
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'tableNumber',
              lower: [tableNumber],
              includeLower: false,
              upper: [],
            ));
      } else {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'tableNumber',
              lower: [tableNumber],
              includeLower: false,
              upper: [],
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'tableNumber',
              lower: [],
              upper: [tableNumber],
              includeUpper: false,
            ));
      }
    });
  }

  QueryBuilder<OrderEntry, OrderEntry, QAfterWhereClause>
      tableNumberGreaterThan(
    String tableNumber, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.between(
        indexName: r'tableNumber',
        lower: [tableNumber],
        includeLower: include,
        upper: [],
      ));
    });
  }

  QueryBuilder<OrderEntry, OrderEntry, QAfterWhereClause> tableNumberLessThan(
    String tableNumber, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.between(
        indexName: r'tableNumber',
        lower: [],
        upper: [tableNumber],
        includeUpper: include,
      ));
    });
  }

  QueryBuilder<OrderEntry, OrderEntry, QAfterWhereClause> tableNumberBetween(
    String lowerTableNumber,
    String upperTableNumber, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.between(
        indexName: r'tableNumber',
        lower: [lowerTableNumber],
        includeLower: includeLower,
        upper: [upperTableNumber],
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<OrderEntry, OrderEntry, QAfterWhereClause> tableNumberStartsWith(
      String TableNumberPrefix) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.between(
        indexName: r'tableNumber',
        lower: [TableNumberPrefix],
        upper: ['$TableNumberPrefix\u{FFFFF}'],
      ));
    });
  }

  QueryBuilder<OrderEntry, OrderEntry, QAfterWhereClause> tableNumberIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.equalTo(
        indexName: r'tableNumber',
        value: [''],
      ));
    });
  }

  QueryBuilder<OrderEntry, OrderEntry, QAfterWhereClause>
      tableNumberIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(IndexWhereClause.lessThan(
              indexName: r'tableNumber',
              upper: [''],
            ))
            .addWhereClause(IndexWhereClause.greaterThan(
              indexName: r'tableNumber',
              lower: [''],
            ));
      } else {
        return query
            .addWhereClause(IndexWhereClause.greaterThan(
              indexName: r'tableNumber',
              lower: [''],
            ))
            .addWhereClause(IndexWhereClause.lessThan(
              indexName: r'tableNumber',
              upper: [''],
            ));
      }
    });
  }

  QueryBuilder<OrderEntry, OrderEntry, QAfterWhereClause> paymentTypeEqualTo(
      String paymentType) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.equalTo(
        indexName: r'paymentType',
        value: [paymentType],
      ));
    });
  }

  QueryBuilder<OrderEntry, OrderEntry, QAfterWhereClause> paymentTypeNotEqualTo(
      String paymentType) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'paymentType',
              lower: [],
              upper: [paymentType],
              includeUpper: false,
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'paymentType',
              lower: [paymentType],
              includeLower: false,
              upper: [],
            ));
      } else {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'paymentType',
              lower: [paymentType],
              includeLower: false,
              upper: [],
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'paymentType',
              lower: [],
              upper: [paymentType],
              includeUpper: false,
            ));
      }
    });
  }
}

extension OrderEntryQueryFilter
    on QueryBuilder<OrderEntry, OrderEntry, QFilterCondition> {
  QueryBuilder<OrderEntry, OrderEntry, QAfterFilterCondition> idEqualTo(
      Id value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<OrderEntry, OrderEntry, QAfterFilterCondition> idGreaterThan(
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

  QueryBuilder<OrderEntry, OrderEntry, QAfterFilterCondition> idLessThan(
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

  QueryBuilder<OrderEntry, OrderEntry, QAfterFilterCondition> idBetween(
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

  QueryBuilder<OrderEntry, OrderEntry, QAfterFilterCondition> itemsEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'items',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<OrderEntry, OrderEntry, QAfterFilterCondition> itemsGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'items',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<OrderEntry, OrderEntry, QAfterFilterCondition> itemsLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'items',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<OrderEntry, OrderEntry, QAfterFilterCondition> itemsBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'items',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<OrderEntry, OrderEntry, QAfterFilterCondition> itemsStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'items',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<OrderEntry, OrderEntry, QAfterFilterCondition> itemsEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'items',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<OrderEntry, OrderEntry, QAfterFilterCondition> itemsContains(
      String value,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'items',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<OrderEntry, OrderEntry, QAfterFilterCondition> itemsMatches(
      String pattern,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'items',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<OrderEntry, OrderEntry, QAfterFilterCondition> itemsIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'items',
        value: '',
      ));
    });
  }

  QueryBuilder<OrderEntry, OrderEntry, QAfterFilterCondition>
      itemsIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'items',
        value: '',
      ));
    });
  }

  QueryBuilder<OrderEntry, OrderEntry, QAfterFilterCondition> orderDateEqualTo(
      DateTime value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'orderDate',
        value: value,
      ));
    });
  }

  QueryBuilder<OrderEntry, OrderEntry, QAfterFilterCondition>
      orderDateGreaterThan(
    DateTime value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'orderDate',
        value: value,
      ));
    });
  }

  QueryBuilder<OrderEntry, OrderEntry, QAfterFilterCondition> orderDateLessThan(
    DateTime value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'orderDate',
        value: value,
      ));
    });
  }

  QueryBuilder<OrderEntry, OrderEntry, QAfterFilterCondition> orderDateBetween(
    DateTime lower,
    DateTime upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'orderDate',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<OrderEntry, OrderEntry, QAfterFilterCondition>
      paymentTypeEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'paymentType',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<OrderEntry, OrderEntry, QAfterFilterCondition>
      paymentTypeGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'paymentType',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<OrderEntry, OrderEntry, QAfterFilterCondition>
      paymentTypeLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'paymentType',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<OrderEntry, OrderEntry, QAfterFilterCondition>
      paymentTypeBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'paymentType',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<OrderEntry, OrderEntry, QAfterFilterCondition>
      paymentTypeStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'paymentType',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<OrderEntry, OrderEntry, QAfterFilterCondition>
      paymentTypeEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'paymentType',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<OrderEntry, OrderEntry, QAfterFilterCondition>
      paymentTypeContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'paymentType',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<OrderEntry, OrderEntry, QAfterFilterCondition>
      paymentTypeMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'paymentType',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<OrderEntry, OrderEntry, QAfterFilterCondition>
      paymentTypeIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'paymentType',
        value: '',
      ));
    });
  }

  QueryBuilder<OrderEntry, OrderEntry, QAfterFilterCondition>
      paymentTypeIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'paymentType',
        value: '',
      ));
    });
  }

  QueryBuilder<OrderEntry, OrderEntry, QAfterFilterCondition>
      tableNumberEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'tableNumber',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<OrderEntry, OrderEntry, QAfterFilterCondition>
      tableNumberGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'tableNumber',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<OrderEntry, OrderEntry, QAfterFilterCondition>
      tableNumberLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'tableNumber',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<OrderEntry, OrderEntry, QAfterFilterCondition>
      tableNumberBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'tableNumber',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<OrderEntry, OrderEntry, QAfterFilterCondition>
      tableNumberStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'tableNumber',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<OrderEntry, OrderEntry, QAfterFilterCondition>
      tableNumberEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'tableNumber',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<OrderEntry, OrderEntry, QAfterFilterCondition>
      tableNumberContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'tableNumber',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<OrderEntry, OrderEntry, QAfterFilterCondition>
      tableNumberMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'tableNumber',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<OrderEntry, OrderEntry, QAfterFilterCondition>
      tableNumberIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'tableNumber',
        value: '',
      ));
    });
  }

  QueryBuilder<OrderEntry, OrderEntry, QAfterFilterCondition>
      tableNumberIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'tableNumber',
        value: '',
      ));
    });
  }

  QueryBuilder<OrderEntry, OrderEntry, QAfterFilterCondition> totalBillEqualTo(
    double value, {
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'totalBill',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<OrderEntry, OrderEntry, QAfterFilterCondition>
      totalBillGreaterThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'totalBill',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<OrderEntry, OrderEntry, QAfterFilterCondition> totalBillLessThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'totalBill',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<OrderEntry, OrderEntry, QAfterFilterCondition> totalBillBetween(
    double lower,
    double upper, {
    bool includeLower = true,
    bool includeUpper = true,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'totalBill',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        epsilon: epsilon,
      ));
    });
  }
}

extension OrderEntryQueryObject
    on QueryBuilder<OrderEntry, OrderEntry, QFilterCondition> {}

extension OrderEntryQueryLinks
    on QueryBuilder<OrderEntry, OrderEntry, QFilterCondition> {}

extension OrderEntryQuerySortBy
    on QueryBuilder<OrderEntry, OrderEntry, QSortBy> {
  QueryBuilder<OrderEntry, OrderEntry, QAfterSortBy> sortByItems() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'items', Sort.asc);
    });
  }

  QueryBuilder<OrderEntry, OrderEntry, QAfterSortBy> sortByItemsDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'items', Sort.desc);
    });
  }

  QueryBuilder<OrderEntry, OrderEntry, QAfterSortBy> sortByOrderDate() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'orderDate', Sort.asc);
    });
  }

  QueryBuilder<OrderEntry, OrderEntry, QAfterSortBy> sortByOrderDateDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'orderDate', Sort.desc);
    });
  }

  QueryBuilder<OrderEntry, OrderEntry, QAfterSortBy> sortByPaymentType() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'paymentType', Sort.asc);
    });
  }

  QueryBuilder<OrderEntry, OrderEntry, QAfterSortBy> sortByPaymentTypeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'paymentType', Sort.desc);
    });
  }

  QueryBuilder<OrderEntry, OrderEntry, QAfterSortBy> sortByTableNumber() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'tableNumber', Sort.asc);
    });
  }

  QueryBuilder<OrderEntry, OrderEntry, QAfterSortBy> sortByTableNumberDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'tableNumber', Sort.desc);
    });
  }

  QueryBuilder<OrderEntry, OrderEntry, QAfterSortBy> sortByTotalBill() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'totalBill', Sort.asc);
    });
  }

  QueryBuilder<OrderEntry, OrderEntry, QAfterSortBy> sortByTotalBillDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'totalBill', Sort.desc);
    });
  }
}

extension OrderEntryQuerySortThenBy
    on QueryBuilder<OrderEntry, OrderEntry, QSortThenBy> {
  QueryBuilder<OrderEntry, OrderEntry, QAfterSortBy> thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<OrderEntry, OrderEntry, QAfterSortBy> thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<OrderEntry, OrderEntry, QAfterSortBy> thenByItems() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'items', Sort.asc);
    });
  }

  QueryBuilder<OrderEntry, OrderEntry, QAfterSortBy> thenByItemsDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'items', Sort.desc);
    });
  }

  QueryBuilder<OrderEntry, OrderEntry, QAfterSortBy> thenByOrderDate() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'orderDate', Sort.asc);
    });
  }

  QueryBuilder<OrderEntry, OrderEntry, QAfterSortBy> thenByOrderDateDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'orderDate', Sort.desc);
    });
  }

  QueryBuilder<OrderEntry, OrderEntry, QAfterSortBy> thenByPaymentType() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'paymentType', Sort.asc);
    });
  }

  QueryBuilder<OrderEntry, OrderEntry, QAfterSortBy> thenByPaymentTypeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'paymentType', Sort.desc);
    });
  }

  QueryBuilder<OrderEntry, OrderEntry, QAfterSortBy> thenByTableNumber() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'tableNumber', Sort.asc);
    });
  }

  QueryBuilder<OrderEntry, OrderEntry, QAfterSortBy> thenByTableNumberDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'tableNumber', Sort.desc);
    });
  }

  QueryBuilder<OrderEntry, OrderEntry, QAfterSortBy> thenByTotalBill() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'totalBill', Sort.asc);
    });
  }

  QueryBuilder<OrderEntry, OrderEntry, QAfterSortBy> thenByTotalBillDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'totalBill', Sort.desc);
    });
  }
}

extension OrderEntryQueryWhereDistinct
    on QueryBuilder<OrderEntry, OrderEntry, QDistinct> {
  QueryBuilder<OrderEntry, OrderEntry, QDistinct> distinctByItems(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'items', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<OrderEntry, OrderEntry, QDistinct> distinctByOrderDate() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'orderDate');
    });
  }

  QueryBuilder<OrderEntry, OrderEntry, QDistinct> distinctByPaymentType(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'paymentType', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<OrderEntry, OrderEntry, QDistinct> distinctByTableNumber(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'tableNumber', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<OrderEntry, OrderEntry, QDistinct> distinctByTotalBill() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'totalBill');
    });
  }
}

extension OrderEntryQueryProperty
    on QueryBuilder<OrderEntry, OrderEntry, QQueryProperty> {
  QueryBuilder<OrderEntry, int, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<OrderEntry, String, QQueryOperations> itemsProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'items');
    });
  }

  QueryBuilder<OrderEntry, DateTime, QQueryOperations> orderDateProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'orderDate');
    });
  }

  QueryBuilder<OrderEntry, String, QQueryOperations> paymentTypeProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'paymentType');
    });
  }

  QueryBuilder<OrderEntry, String, QQueryOperations> tableNumberProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'tableNumber');
    });
  }

  QueryBuilder<OrderEntry, double, QQueryOperations> totalBillProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'totalBill');
    });
  }
}
