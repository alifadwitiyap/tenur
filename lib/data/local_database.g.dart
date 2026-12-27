// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'local_database.dart';

// **************************************************************************
// MoorGenerator
// **************************************************************************

// ignore_for_file: type=lint
class TenurItem extends DataClass implements Insertable<TenurItem> {
  final String id;
  final String name;
  final String category;
  final int purchasePrice;
  final DateTime? purchaseDate;
  final int targetDays;
  final int benchmarkPrice;
  final int benchmarkLifespanDays;
  final int financingFee;
  final int status;
  final DateTime? coolingOffUntil;
  final DateTime? retiredAt;
  final int? realizedResaleValue;
  final int? commitmentLossAtRetirement;
  final bool isBenchmarkCustom;
  TenurItem(
      {required this.id,
      required this.name,
      required this.category,
      required this.purchasePrice,
      this.purchaseDate,
      required this.targetDays,
      required this.benchmarkPrice,
      required this.benchmarkLifespanDays,
      required this.financingFee,
      required this.status,
      this.coolingOffUntil,
      this.retiredAt,
      this.realizedResaleValue,
      this.commitmentLossAtRetirement,
      required this.isBenchmarkCustom});
  factory TenurItem.fromData(Map<String, dynamic> data, {String? prefix}) {
    final effectivePrefix = prefix ?? '';
    return TenurItem(
      id: const StringType()
          .mapFromDatabaseResponse(data['${effectivePrefix}id'])!,
      name: const StringType()
          .mapFromDatabaseResponse(data['${effectivePrefix}name'])!,
      category: const StringType()
          .mapFromDatabaseResponse(data['${effectivePrefix}category'])!,
      purchasePrice: const IntType()
          .mapFromDatabaseResponse(data['${effectivePrefix}purchase_price'])!,
      purchaseDate: const DateTimeType()
          .mapFromDatabaseResponse(data['${effectivePrefix}purchase_date']),
      targetDays: const IntType()
          .mapFromDatabaseResponse(data['${effectivePrefix}target_days'])!,
      benchmarkPrice: const IntType()
          .mapFromDatabaseResponse(data['${effectivePrefix}benchmark_price'])!,
      benchmarkLifespanDays: const IntType().mapFromDatabaseResponse(
          data['${effectivePrefix}benchmark_lifespan_days'])!,
      financingFee: const IntType()
          .mapFromDatabaseResponse(data['${effectivePrefix}financing_fee'])!,
      status: const IntType()
          .mapFromDatabaseResponse(data['${effectivePrefix}status'])!,
      coolingOffUntil: const DateTimeType()
          .mapFromDatabaseResponse(data['${effectivePrefix}cooling_off_until']),
      retiredAt: const DateTimeType()
          .mapFromDatabaseResponse(data['${effectivePrefix}retired_at']),
      realizedResaleValue: const IntType().mapFromDatabaseResponse(
          data['${effectivePrefix}realized_resale_value']),
      commitmentLossAtRetirement: const IntType().mapFromDatabaseResponse(
          data['${effectivePrefix}commitment_loss_at_retirement']),
      isBenchmarkCustom: const BoolType().mapFromDatabaseResponse(
          data['${effectivePrefix}is_benchmark_custom'])!,
    );
  }
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    map['category'] = Variable<String>(category);
    map['purchase_price'] = Variable<int>(purchasePrice);
    if (!nullToAbsent || purchaseDate != null) {
      map['purchase_date'] = Variable<DateTime?>(purchaseDate);
    }
    map['target_days'] = Variable<int>(targetDays);
    map['benchmark_price'] = Variable<int>(benchmarkPrice);
    map['benchmark_lifespan_days'] = Variable<int>(benchmarkLifespanDays);
    map['financing_fee'] = Variable<int>(financingFee);
    map['status'] = Variable<int>(status);
    if (!nullToAbsent || coolingOffUntil != null) {
      map['cooling_off_until'] = Variable<DateTime?>(coolingOffUntil);
    }
    if (!nullToAbsent || retiredAt != null) {
      map['retired_at'] = Variable<DateTime?>(retiredAt);
    }
    if (!nullToAbsent || realizedResaleValue != null) {
      map['realized_resale_value'] = Variable<int?>(realizedResaleValue);
    }
    if (!nullToAbsent || commitmentLossAtRetirement != null) {
      map['commitment_loss_at_retirement'] =
          Variable<int?>(commitmentLossAtRetirement);
    }
    map['is_benchmark_custom'] = Variable<bool>(isBenchmarkCustom);
    return map;
  }

  TenurItemsCompanion toCompanion(bool nullToAbsent) {
    return TenurItemsCompanion(
      id: Value(id),
      name: Value(name),
      category: Value(category),
      purchasePrice: Value(purchasePrice),
      purchaseDate: purchaseDate == null && nullToAbsent
          ? const Value.absent()
          : Value(purchaseDate),
      targetDays: Value(targetDays),
      benchmarkPrice: Value(benchmarkPrice),
      benchmarkLifespanDays: Value(benchmarkLifespanDays),
      financingFee: Value(financingFee),
      status: Value(status),
      coolingOffUntil: coolingOffUntil == null && nullToAbsent
          ? const Value.absent()
          : Value(coolingOffUntil),
      retiredAt: retiredAt == null && nullToAbsent
          ? const Value.absent()
          : Value(retiredAt),
      realizedResaleValue: realizedResaleValue == null && nullToAbsent
          ? const Value.absent()
          : Value(realizedResaleValue),
      commitmentLossAtRetirement:
          commitmentLossAtRetirement == null && nullToAbsent
              ? const Value.absent()
              : Value(commitmentLossAtRetirement),
      isBenchmarkCustom: Value(isBenchmarkCustom),
    );
  }

  factory TenurItem.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TenurItem(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      category: serializer.fromJson<String>(json['category']),
      purchasePrice: serializer.fromJson<int>(json['purchasePrice']),
      purchaseDate: serializer.fromJson<DateTime?>(json['purchaseDate']),
      targetDays: serializer.fromJson<int>(json['targetDays']),
      benchmarkPrice: serializer.fromJson<int>(json['benchmarkPrice']),
      benchmarkLifespanDays:
          serializer.fromJson<int>(json['benchmarkLifespanDays']),
      financingFee: serializer.fromJson<int>(json['financingFee']),
      status: serializer.fromJson<int>(json['status']),
      coolingOffUntil: serializer.fromJson<DateTime?>(json['coolingOffUntil']),
      retiredAt: serializer.fromJson<DateTime?>(json['retiredAt']),
      realizedResaleValue:
          serializer.fromJson<int?>(json['realizedResaleValue']),
      commitmentLossAtRetirement:
          serializer.fromJson<int?>(json['commitmentLossAtRetirement']),
      isBenchmarkCustom: serializer.fromJson<bool>(json['isBenchmarkCustom']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'category': serializer.toJson<String>(category),
      'purchasePrice': serializer.toJson<int>(purchasePrice),
      'purchaseDate': serializer.toJson<DateTime?>(purchaseDate),
      'targetDays': serializer.toJson<int>(targetDays),
      'benchmarkPrice': serializer.toJson<int>(benchmarkPrice),
      'benchmarkLifespanDays': serializer.toJson<int>(benchmarkLifespanDays),
      'financingFee': serializer.toJson<int>(financingFee),
      'status': serializer.toJson<int>(status),
      'coolingOffUntil': serializer.toJson<DateTime?>(coolingOffUntil),
      'retiredAt': serializer.toJson<DateTime?>(retiredAt),
      'realizedResaleValue': serializer.toJson<int?>(realizedResaleValue),
      'commitmentLossAtRetirement':
          serializer.toJson<int?>(commitmentLossAtRetirement),
      'isBenchmarkCustom': serializer.toJson<bool>(isBenchmarkCustom),
    };
  }

  TenurItem copyWith(
          {String? id,
          String? name,
          String? category,
          int? purchasePrice,
          DateTime? purchaseDate,
          int? targetDays,
          int? benchmarkPrice,
          int? benchmarkLifespanDays,
          int? financingFee,
          int? status,
          DateTime? coolingOffUntil,
          DateTime? retiredAt,
          int? realizedResaleValue,
          int? commitmentLossAtRetirement,
          bool? isBenchmarkCustom}) =>
      TenurItem(
        id: id ?? this.id,
        name: name ?? this.name,
        category: category ?? this.category,
        purchasePrice: purchasePrice ?? this.purchasePrice,
        purchaseDate: purchaseDate ?? this.purchaseDate,
        targetDays: targetDays ?? this.targetDays,
        benchmarkPrice: benchmarkPrice ?? this.benchmarkPrice,
        benchmarkLifespanDays:
            benchmarkLifespanDays ?? this.benchmarkLifespanDays,
        financingFee: financingFee ?? this.financingFee,
        status: status ?? this.status,
        coolingOffUntil: coolingOffUntil ?? this.coolingOffUntil,
        retiredAt: retiredAt ?? this.retiredAt,
        realizedResaleValue: realizedResaleValue ?? this.realizedResaleValue,
        commitmentLossAtRetirement:
            commitmentLossAtRetirement ?? this.commitmentLossAtRetirement,
        isBenchmarkCustom: isBenchmarkCustom ?? this.isBenchmarkCustom,
      );
  @override
  String toString() {
    return (StringBuffer('TenurItem(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('category: $category, ')
          ..write('purchasePrice: $purchasePrice, ')
          ..write('purchaseDate: $purchaseDate, ')
          ..write('targetDays: $targetDays, ')
          ..write('benchmarkPrice: $benchmarkPrice, ')
          ..write('benchmarkLifespanDays: $benchmarkLifespanDays, ')
          ..write('financingFee: $financingFee, ')
          ..write('status: $status, ')
          ..write('coolingOffUntil: $coolingOffUntil, ')
          ..write('retiredAt: $retiredAt, ')
          ..write('realizedResaleValue: $realizedResaleValue, ')
          ..write('commitmentLossAtRetirement: $commitmentLossAtRetirement, ')
          ..write('isBenchmarkCustom: $isBenchmarkCustom')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id,
      name,
      category,
      purchasePrice,
      purchaseDate,
      targetDays,
      benchmarkPrice,
      benchmarkLifespanDays,
      financingFee,
      status,
      coolingOffUntil,
      retiredAt,
      realizedResaleValue,
      commitmentLossAtRetirement,
      isBenchmarkCustom);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TenurItem &&
          other.id == this.id &&
          other.name == this.name &&
          other.category == this.category &&
          other.purchasePrice == this.purchasePrice &&
          other.purchaseDate == this.purchaseDate &&
          other.targetDays == this.targetDays &&
          other.benchmarkPrice == this.benchmarkPrice &&
          other.benchmarkLifespanDays == this.benchmarkLifespanDays &&
          other.financingFee == this.financingFee &&
          other.status == this.status &&
          other.coolingOffUntil == this.coolingOffUntil &&
          other.retiredAt == this.retiredAt &&
          other.realizedResaleValue == this.realizedResaleValue &&
          other.commitmentLossAtRetirement == this.commitmentLossAtRetirement &&
          other.isBenchmarkCustom == this.isBenchmarkCustom);
}

class TenurItemsCompanion extends UpdateCompanion<TenurItem> {
  final Value<String> id;
  final Value<String> name;
  final Value<String> category;
  final Value<int> purchasePrice;
  final Value<DateTime?> purchaseDate;
  final Value<int> targetDays;
  final Value<int> benchmarkPrice;
  final Value<int> benchmarkLifespanDays;
  final Value<int> financingFee;
  final Value<int> status;
  final Value<DateTime?> coolingOffUntil;
  final Value<DateTime?> retiredAt;
  final Value<int?> realizedResaleValue;
  final Value<int?> commitmentLossAtRetirement;
  final Value<bool> isBenchmarkCustom;
  const TenurItemsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.category = const Value.absent(),
    this.purchasePrice = const Value.absent(),
    this.purchaseDate = const Value.absent(),
    this.targetDays = const Value.absent(),
    this.benchmarkPrice = const Value.absent(),
    this.benchmarkLifespanDays = const Value.absent(),
    this.financingFee = const Value.absent(),
    this.status = const Value.absent(),
    this.coolingOffUntil = const Value.absent(),
    this.retiredAt = const Value.absent(),
    this.realizedResaleValue = const Value.absent(),
    this.commitmentLossAtRetirement = const Value.absent(),
    this.isBenchmarkCustom = const Value.absent(),
  });
  TenurItemsCompanion.insert({
    required String id,
    required String name,
    required String category,
    required int purchasePrice,
    this.purchaseDate = const Value.absent(),
    required int targetDays,
    required int benchmarkPrice,
    required int benchmarkLifespanDays,
    this.financingFee = const Value.absent(),
    required int status,
    this.coolingOffUntil = const Value.absent(),
    this.retiredAt = const Value.absent(),
    this.realizedResaleValue = const Value.absent(),
    this.commitmentLossAtRetirement = const Value.absent(),
    this.isBenchmarkCustom = const Value.absent(),
  })  : id = Value(id),
        name = Value(name),
        category = Value(category),
        purchasePrice = Value(purchasePrice),
        targetDays = Value(targetDays),
        benchmarkPrice = Value(benchmarkPrice),
        benchmarkLifespanDays = Value(benchmarkLifespanDays),
        status = Value(status);
  static Insertable<TenurItem> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<String>? category,
    Expression<int>? purchasePrice,
    Expression<DateTime?>? purchaseDate,
    Expression<int>? targetDays,
    Expression<int>? benchmarkPrice,
    Expression<int>? benchmarkLifespanDays,
    Expression<int>? financingFee,
    Expression<int>? status,
    Expression<DateTime?>? coolingOffUntil,
    Expression<DateTime?>? retiredAt,
    Expression<int?>? realizedResaleValue,
    Expression<int?>? commitmentLossAtRetirement,
    Expression<bool>? isBenchmarkCustom,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (category != null) 'category': category,
      if (purchasePrice != null) 'purchase_price': purchasePrice,
      if (purchaseDate != null) 'purchase_date': purchaseDate,
      if (targetDays != null) 'target_days': targetDays,
      if (benchmarkPrice != null) 'benchmark_price': benchmarkPrice,
      if (benchmarkLifespanDays != null)
        'benchmark_lifespan_days': benchmarkLifespanDays,
      if (financingFee != null) 'financing_fee': financingFee,
      if (status != null) 'status': status,
      if (coolingOffUntil != null) 'cooling_off_until': coolingOffUntil,
      if (retiredAt != null) 'retired_at': retiredAt,
      if (realizedResaleValue != null)
        'realized_resale_value': realizedResaleValue,
      if (commitmentLossAtRetirement != null)
        'commitment_loss_at_retirement': commitmentLossAtRetirement,
      if (isBenchmarkCustom != null) 'is_benchmark_custom': isBenchmarkCustom,
    });
  }

  TenurItemsCompanion copyWith(
      {Value<String>? id,
      Value<String>? name,
      Value<String>? category,
      Value<int>? purchasePrice,
      Value<DateTime?>? purchaseDate,
      Value<int>? targetDays,
      Value<int>? benchmarkPrice,
      Value<int>? benchmarkLifespanDays,
      Value<int>? financingFee,
      Value<int>? status,
      Value<DateTime?>? coolingOffUntil,
      Value<DateTime?>? retiredAt,
      Value<int?>? realizedResaleValue,
      Value<int?>? commitmentLossAtRetirement,
      Value<bool>? isBenchmarkCustom}) {
    return TenurItemsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      category: category ?? this.category,
      purchasePrice: purchasePrice ?? this.purchasePrice,
      purchaseDate: purchaseDate ?? this.purchaseDate,
      targetDays: targetDays ?? this.targetDays,
      benchmarkPrice: benchmarkPrice ?? this.benchmarkPrice,
      benchmarkLifespanDays:
          benchmarkLifespanDays ?? this.benchmarkLifespanDays,
      financingFee: financingFee ?? this.financingFee,
      status: status ?? this.status,
      coolingOffUntil: coolingOffUntil ?? this.coolingOffUntil,
      retiredAt: retiredAt ?? this.retiredAt,
      realizedResaleValue: realizedResaleValue ?? this.realizedResaleValue,
      commitmentLossAtRetirement:
          commitmentLossAtRetirement ?? this.commitmentLossAtRetirement,
      isBenchmarkCustom: isBenchmarkCustom ?? this.isBenchmarkCustom,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (category.present) {
      map['category'] = Variable<String>(category.value);
    }
    if (purchasePrice.present) {
      map['purchase_price'] = Variable<int>(purchasePrice.value);
    }
    if (purchaseDate.present) {
      map['purchase_date'] = Variable<DateTime?>(purchaseDate.value);
    }
    if (targetDays.present) {
      map['target_days'] = Variable<int>(targetDays.value);
    }
    if (benchmarkPrice.present) {
      map['benchmark_price'] = Variable<int>(benchmarkPrice.value);
    }
    if (benchmarkLifespanDays.present) {
      map['benchmark_lifespan_days'] =
          Variable<int>(benchmarkLifespanDays.value);
    }
    if (financingFee.present) {
      map['financing_fee'] = Variable<int>(financingFee.value);
    }
    if (status.present) {
      map['status'] = Variable<int>(status.value);
    }
    if (coolingOffUntil.present) {
      map['cooling_off_until'] = Variable<DateTime?>(coolingOffUntil.value);
    }
    if (retiredAt.present) {
      map['retired_at'] = Variable<DateTime?>(retiredAt.value);
    }
    if (realizedResaleValue.present) {
      map['realized_resale_value'] = Variable<int?>(realizedResaleValue.value);
    }
    if (commitmentLossAtRetirement.present) {
      map['commitment_loss_at_retirement'] =
          Variable<int?>(commitmentLossAtRetirement.value);
    }
    if (isBenchmarkCustom.present) {
      map['is_benchmark_custom'] = Variable<bool>(isBenchmarkCustom.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TenurItemsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('category: $category, ')
          ..write('purchasePrice: $purchasePrice, ')
          ..write('purchaseDate: $purchaseDate, ')
          ..write('targetDays: $targetDays, ')
          ..write('benchmarkPrice: $benchmarkPrice, ')
          ..write('benchmarkLifespanDays: $benchmarkLifespanDays, ')
          ..write('financingFee: $financingFee, ')
          ..write('status: $status, ')
          ..write('coolingOffUntil: $coolingOffUntil, ')
          ..write('retiredAt: $retiredAt, ')
          ..write('realizedResaleValue: $realizedResaleValue, ')
          ..write('commitmentLossAtRetirement: $commitmentLossAtRetirement, ')
          ..write('isBenchmarkCustom: $isBenchmarkCustom')
          ..write(')'))
        .toString();
  }
}

class $TenurItemsTable extends TenurItems
    with TableInfo<$TenurItemsTable, TenurItem> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TenurItemsTable(this.attachedDatabase, [this._alias]);
  final VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String?> id = GeneratedColumn<String?>(
      'id', aliasedName, false,
      type: const StringType(), requiredDuringInsert: true);
  final VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String?> name = GeneratedColumn<String?>(
      'name', aliasedName, false,
      type: const StringType(), requiredDuringInsert: true);
  final VerificationMeta _categoryMeta = const VerificationMeta('category');
  @override
  late final GeneratedColumn<String?> category = GeneratedColumn<String?>(
      'category', aliasedName, false,
      type: const StringType(), requiredDuringInsert: true);
  final VerificationMeta _purchasePriceMeta =
      const VerificationMeta('purchasePrice');
  @override
  late final GeneratedColumn<int?> purchasePrice = GeneratedColumn<int?>(
      'purchase_price', aliasedName, false,
      type: const IntType(), requiredDuringInsert: true);
  final VerificationMeta _purchaseDateMeta =
      const VerificationMeta('purchaseDate');
  @override
  late final GeneratedColumn<DateTime?> purchaseDate =
      GeneratedColumn<DateTime?>('purchase_date', aliasedName, true,
          type: const IntType(), requiredDuringInsert: false);
  final VerificationMeta _targetDaysMeta = const VerificationMeta('targetDays');
  @override
  late final GeneratedColumn<int?> targetDays = GeneratedColumn<int?>(
      'target_days', aliasedName, false,
      type: const IntType(), requiredDuringInsert: true);
  final VerificationMeta _benchmarkPriceMeta =
      const VerificationMeta('benchmarkPrice');
  @override
  late final GeneratedColumn<int?> benchmarkPrice = GeneratedColumn<int?>(
      'benchmark_price', aliasedName, false,
      type: const IntType(), requiredDuringInsert: true);
  final VerificationMeta _benchmarkLifespanDaysMeta =
      const VerificationMeta('benchmarkLifespanDays');
  @override
  late final GeneratedColumn<int?> benchmarkLifespanDays =
      GeneratedColumn<int?>('benchmark_lifespan_days', aliasedName, false,
          type: const IntType(), requiredDuringInsert: true);
  final VerificationMeta _financingFeeMeta =
      const VerificationMeta('financingFee');
  @override
  late final GeneratedColumn<int?> financingFee = GeneratedColumn<int?>(
      'financing_fee', aliasedName, false,
      type: const IntType(),
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  final VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<int?> status = GeneratedColumn<int?>(
      'status', aliasedName, false,
      type: const IntType(), requiredDuringInsert: true);
  final VerificationMeta _coolingOffUntilMeta =
      const VerificationMeta('coolingOffUntil');
  @override
  late final GeneratedColumn<DateTime?> coolingOffUntil =
      GeneratedColumn<DateTime?>('cooling_off_until', aliasedName, true,
          type: const IntType(), requiredDuringInsert: false);
  final VerificationMeta _retiredAtMeta = const VerificationMeta('retiredAt');
  @override
  late final GeneratedColumn<DateTime?> retiredAt = GeneratedColumn<DateTime?>(
      'retired_at', aliasedName, true,
      type: const IntType(), requiredDuringInsert: false);
  final VerificationMeta _realizedResaleValueMeta =
      const VerificationMeta('realizedResaleValue');
  @override
  late final GeneratedColumn<int?> realizedResaleValue = GeneratedColumn<int?>(
      'realized_resale_value', aliasedName, true,
      type: const IntType(), requiredDuringInsert: false);
  final VerificationMeta _commitmentLossAtRetirementMeta =
      const VerificationMeta('commitmentLossAtRetirement');
  @override
  late final GeneratedColumn<int?> commitmentLossAtRetirement =
      GeneratedColumn<int?>('commitment_loss_at_retirement', aliasedName, true,
          type: const IntType(), requiredDuringInsert: false);
  final VerificationMeta _isBenchmarkCustomMeta =
      const VerificationMeta('isBenchmarkCustom');
  @override
  late final GeneratedColumn<bool?> isBenchmarkCustom = GeneratedColumn<bool?>(
      'is_benchmark_custom', aliasedName, false,
      type: const BoolType(),
      requiredDuringInsert: false,
      defaultConstraints: 'CHECK (is_benchmark_custom IN (0, 1))',
      defaultValue: const Constant(false));
  @override
  List<GeneratedColumn> get $columns => [
        id,
        name,
        category,
        purchasePrice,
        purchaseDate,
        targetDays,
        benchmarkPrice,
        benchmarkLifespanDays,
        financingFee,
        status,
        coolingOffUntil,
        retiredAt,
        realizedResaleValue,
        commitmentLossAtRetirement,
        isBenchmarkCustom
      ];
  @override
  String get aliasedName => _alias ?? 'tenur_items';
  @override
  String get actualTableName => 'tenur_items';
  @override
  VerificationContext validateIntegrity(Insertable<TenurItem> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
          _nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('category')) {
      context.handle(_categoryMeta,
          category.isAcceptableOrUnknown(data['category']!, _categoryMeta));
    } else if (isInserting) {
      context.missing(_categoryMeta);
    }
    if (data.containsKey('purchase_price')) {
      context.handle(
          _purchasePriceMeta,
          purchasePrice.isAcceptableOrUnknown(
              data['purchase_price']!, _purchasePriceMeta));
    } else if (isInserting) {
      context.missing(_purchasePriceMeta);
    }
    if (data.containsKey('purchase_date')) {
      context.handle(
          _purchaseDateMeta,
          purchaseDate.isAcceptableOrUnknown(
              data['purchase_date']!, _purchaseDateMeta));
    }
    if (data.containsKey('target_days')) {
      context.handle(
          _targetDaysMeta,
          targetDays.isAcceptableOrUnknown(
              data['target_days']!, _targetDaysMeta));
    } else if (isInserting) {
      context.missing(_targetDaysMeta);
    }
    if (data.containsKey('benchmark_price')) {
      context.handle(
          _benchmarkPriceMeta,
          benchmarkPrice.isAcceptableOrUnknown(
              data['benchmark_price']!, _benchmarkPriceMeta));
    } else if (isInserting) {
      context.missing(_benchmarkPriceMeta);
    }
    if (data.containsKey('benchmark_lifespan_days')) {
      context.handle(
          _benchmarkLifespanDaysMeta,
          benchmarkLifespanDays.isAcceptableOrUnknown(
              data['benchmark_lifespan_days']!, _benchmarkLifespanDaysMeta));
    } else if (isInserting) {
      context.missing(_benchmarkLifespanDaysMeta);
    }
    if (data.containsKey('financing_fee')) {
      context.handle(
          _financingFeeMeta,
          financingFee.isAcceptableOrUnknown(
              data['financing_fee']!, _financingFeeMeta));
    }
    if (data.containsKey('status')) {
      context.handle(_statusMeta,
          status.isAcceptableOrUnknown(data['status']!, _statusMeta));
    } else if (isInserting) {
      context.missing(_statusMeta);
    }
    if (data.containsKey('cooling_off_until')) {
      context.handle(
          _coolingOffUntilMeta,
          coolingOffUntil.isAcceptableOrUnknown(
              data['cooling_off_until']!, _coolingOffUntilMeta));
    }
    if (data.containsKey('retired_at')) {
      context.handle(_retiredAtMeta,
          retiredAt.isAcceptableOrUnknown(data['retired_at']!, _retiredAtMeta));
    }
    if (data.containsKey('realized_resale_value')) {
      context.handle(
          _realizedResaleValueMeta,
          realizedResaleValue.isAcceptableOrUnknown(
              data['realized_resale_value']!, _realizedResaleValueMeta));
    }
    if (data.containsKey('commitment_loss_at_retirement')) {
      context.handle(
          _commitmentLossAtRetirementMeta,
          commitmentLossAtRetirement.isAcceptableOrUnknown(
              data['commitment_loss_at_retirement']!,
              _commitmentLossAtRetirementMeta));
    }
    if (data.containsKey('is_benchmark_custom')) {
      context.handle(
          _isBenchmarkCustomMeta,
          isBenchmarkCustom.isAcceptableOrUnknown(
              data['is_benchmark_custom']!, _isBenchmarkCustomMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  TenurItem map(Map<String, dynamic> data, {String? tablePrefix}) {
    return TenurItem.fromData(data,
        prefix: tablePrefix != null ? '$tablePrefix.' : null);
  }

  @override
  $TenurItemsTable createAlias(String alias) {
    return $TenurItemsTable(attachedDatabase, alias);
  }
}

class TenurMaintenanceData extends DataClass
    implements Insertable<TenurMaintenanceData> {
  final String id;
  final String itemId;
  final DateTime date;
  final int amount;
  final String note;
  TenurMaintenanceData(
      {required this.id,
      required this.itemId,
      required this.date,
      required this.amount,
      required this.note});
  factory TenurMaintenanceData.fromData(Map<String, dynamic> data,
      {String? prefix}) {
    final effectivePrefix = prefix ?? '';
    return TenurMaintenanceData(
      id: const StringType()
          .mapFromDatabaseResponse(data['${effectivePrefix}id'])!,
      itemId: const StringType()
          .mapFromDatabaseResponse(data['${effectivePrefix}item_id'])!,
      date: const DateTimeType()
          .mapFromDatabaseResponse(data['${effectivePrefix}date'])!,
      amount: const IntType()
          .mapFromDatabaseResponse(data['${effectivePrefix}amount'])!,
      note: const StringType()
          .mapFromDatabaseResponse(data['${effectivePrefix}note'])!,
    );
  }
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['item_id'] = Variable<String>(itemId);
    map['date'] = Variable<DateTime>(date);
    map['amount'] = Variable<int>(amount);
    map['note'] = Variable<String>(note);
    return map;
  }

  TenurMaintenanceCompanion toCompanion(bool nullToAbsent) {
    return TenurMaintenanceCompanion(
      id: Value(id),
      itemId: Value(itemId),
      date: Value(date),
      amount: Value(amount),
      note: Value(note),
    );
  }

  factory TenurMaintenanceData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TenurMaintenanceData(
      id: serializer.fromJson<String>(json['id']),
      itemId: serializer.fromJson<String>(json['itemId']),
      date: serializer.fromJson<DateTime>(json['date']),
      amount: serializer.fromJson<int>(json['amount']),
      note: serializer.fromJson<String>(json['note']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'itemId': serializer.toJson<String>(itemId),
      'date': serializer.toJson<DateTime>(date),
      'amount': serializer.toJson<int>(amount),
      'note': serializer.toJson<String>(note),
    };
  }

  TenurMaintenanceData copyWith(
          {String? id,
          String? itemId,
          DateTime? date,
          int? amount,
          String? note}) =>
      TenurMaintenanceData(
        id: id ?? this.id,
        itemId: itemId ?? this.itemId,
        date: date ?? this.date,
        amount: amount ?? this.amount,
        note: note ?? this.note,
      );
  @override
  String toString() {
    return (StringBuffer('TenurMaintenanceData(')
          ..write('id: $id, ')
          ..write('itemId: $itemId, ')
          ..write('date: $date, ')
          ..write('amount: $amount, ')
          ..write('note: $note')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, itemId, date, amount, note);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TenurMaintenanceData &&
          other.id == this.id &&
          other.itemId == this.itemId &&
          other.date == this.date &&
          other.amount == this.amount &&
          other.note == this.note);
}

class TenurMaintenanceCompanion extends UpdateCompanion<TenurMaintenanceData> {
  final Value<String> id;
  final Value<String> itemId;
  final Value<DateTime> date;
  final Value<int> amount;
  final Value<String> note;
  const TenurMaintenanceCompanion({
    this.id = const Value.absent(),
    this.itemId = const Value.absent(),
    this.date = const Value.absent(),
    this.amount = const Value.absent(),
    this.note = const Value.absent(),
  });
  TenurMaintenanceCompanion.insert({
    required String id,
    required String itemId,
    required DateTime date,
    required int amount,
    this.note = const Value.absent(),
  })  : id = Value(id),
        itemId = Value(itemId),
        date = Value(date),
        amount = Value(amount);
  static Insertable<TenurMaintenanceData> custom({
    Expression<String>? id,
    Expression<String>? itemId,
    Expression<DateTime>? date,
    Expression<int>? amount,
    Expression<String>? note,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (itemId != null) 'item_id': itemId,
      if (date != null) 'date': date,
      if (amount != null) 'amount': amount,
      if (note != null) 'note': note,
    });
  }

  TenurMaintenanceCompanion copyWith(
      {Value<String>? id,
      Value<String>? itemId,
      Value<DateTime>? date,
      Value<int>? amount,
      Value<String>? note}) {
    return TenurMaintenanceCompanion(
      id: id ?? this.id,
      itemId: itemId ?? this.itemId,
      date: date ?? this.date,
      amount: amount ?? this.amount,
      note: note ?? this.note,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (itemId.present) {
      map['item_id'] = Variable<String>(itemId.value);
    }
    if (date.present) {
      map['date'] = Variable<DateTime>(date.value);
    }
    if (amount.present) {
      map['amount'] = Variable<int>(amount.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TenurMaintenanceCompanion(')
          ..write('id: $id, ')
          ..write('itemId: $itemId, ')
          ..write('date: $date, ')
          ..write('amount: $amount, ')
          ..write('note: $note')
          ..write(')'))
        .toString();
  }
}

class $TenurMaintenanceTable extends TenurMaintenance
    with TableInfo<$TenurMaintenanceTable, TenurMaintenanceData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TenurMaintenanceTable(this.attachedDatabase, [this._alias]);
  final VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String?> id = GeneratedColumn<String?>(
      'id', aliasedName, false,
      type: const StringType(), requiredDuringInsert: true);
  final VerificationMeta _itemIdMeta = const VerificationMeta('itemId');
  @override
  late final GeneratedColumn<String?> itemId = GeneratedColumn<String?>(
      'item_id', aliasedName, false,
      type: const StringType(), requiredDuringInsert: true);
  final VerificationMeta _dateMeta = const VerificationMeta('date');
  @override
  late final GeneratedColumn<DateTime?> date = GeneratedColumn<DateTime?>(
      'date', aliasedName, false,
      type: const IntType(), requiredDuringInsert: true);
  final VerificationMeta _amountMeta = const VerificationMeta('amount');
  @override
  late final GeneratedColumn<int?> amount = GeneratedColumn<int?>(
      'amount', aliasedName, false,
      type: const IntType(), requiredDuringInsert: true);
  final VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String?> note = GeneratedColumn<String?>(
      'note', aliasedName, false,
      type: const StringType(),
      requiredDuringInsert: false,
      defaultValue: const Constant(''));
  @override
  List<GeneratedColumn> get $columns => [id, itemId, date, amount, note];
  @override
  String get aliasedName => _alias ?? 'tenur_maintenance';
  @override
  String get actualTableName => 'tenur_maintenance';
  @override
  VerificationContext validateIntegrity(
      Insertable<TenurMaintenanceData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('item_id')) {
      context.handle(_itemIdMeta,
          itemId.isAcceptableOrUnknown(data['item_id']!, _itemIdMeta));
    } else if (isInserting) {
      context.missing(_itemIdMeta);
    }
    if (data.containsKey('date')) {
      context.handle(
          _dateMeta, date.isAcceptableOrUnknown(data['date']!, _dateMeta));
    } else if (isInserting) {
      context.missing(_dateMeta);
    }
    if (data.containsKey('amount')) {
      context.handle(_amountMeta,
          amount.isAcceptableOrUnknown(data['amount']!, _amountMeta));
    } else if (isInserting) {
      context.missing(_amountMeta);
    }
    if (data.containsKey('note')) {
      context.handle(
          _noteMeta, note.isAcceptableOrUnknown(data['note']!, _noteMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  TenurMaintenanceData map(Map<String, dynamic> data, {String? tablePrefix}) {
    return TenurMaintenanceData.fromData(data,
        prefix: tablePrefix != null ? '$tablePrefix.' : null);
  }

  @override
  $TenurMaintenanceTable createAlias(String alias) {
    return $TenurMaintenanceTable(attachedDatabase, alias);
  }
}

abstract class _$TenurDatabase extends GeneratedDatabase {
  _$TenurDatabase(QueryExecutor e) : super(SqlTypeSystem.defaultInstance, e);
  late final $TenurItemsTable tenurItems = $TenurItemsTable(this);
  late final $TenurMaintenanceTable tenurMaintenance =
      $TenurMaintenanceTable(this);
  @override
  Iterable<TableInfo> get allTables => allSchemaEntities.whereType<TableInfo>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities =>
      [tenurItems, tenurMaintenance];
}
