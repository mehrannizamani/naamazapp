// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $MembersTable extends Members with TableInfo<$MembersTable, Member> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MembersTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
      'name', aliasedName, false,
      additionalChecks:
          GeneratedColumn.checkTextLength(minTextLength: 1, maxTextLength: 40),
      type: DriftSqlType.string,
      requiredDuringInsert: true);
  static const VerificationMeta _avatarColorMeta =
      const VerificationMeta('avatarColor');
  @override
  late final GeneratedColumn<int> avatarColor = GeneratedColumn<int>(
      'avatar_color', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _avatarIconMeta =
      const VerificationMeta('avatarIcon');
  @override
  late final GeneratedColumn<String> avatarIcon = GeneratedColumn<String>(
      'avatar_icon', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _pinHashMeta =
      const VerificationMeta('pinHash');
  @override
  late final GeneratedColumn<String> pinHash = GeneratedColumn<String>(
      'pin_hash', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _pinSaltMeta =
      const VerificationMeta('pinSalt');
  @override
  late final GeneratedColumn<String> pinSalt = GeneratedColumn<String>(
      'pin_salt', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  @override
  late final GeneratedColumnWithTypeConverter<MemberRole, String> role =
      GeneratedColumn<String>('role', aliasedName, false,
              type: DriftSqlType.string, requiredDuringInsert: true)
          .withConverter<MemberRole>($MembersTable.$converterrole);
  static const VerificationMeta _totalPointsMeta =
      const VerificationMeta('totalPoints');
  @override
  late final GeneratedColumn<int> totalPoints = GeneratedColumn<int>(
      'total_points', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: currentDateAndTime);
  static const VerificationMeta _isArchivedMeta =
      const VerificationMeta('isArchived');
  @override
  late final GeneratedColumn<bool> isArchived = GeneratedColumn<bool>(
      'is_archived', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("is_archived" IN (0, 1))'),
      defaultValue: const Constant(false));
  @override
  List<GeneratedColumn> get $columns => [
        id,
        name,
        avatarColor,
        avatarIcon,
        pinHash,
        pinSalt,
        role,
        totalPoints,
        createdAt,
        isArchived
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'members';
  @override
  VerificationContext validateIntegrity(Insertable<Member> instance,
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
    if (data.containsKey('avatar_color')) {
      context.handle(
          _avatarColorMeta,
          avatarColor.isAcceptableOrUnknown(
              data['avatar_color']!, _avatarColorMeta));
    } else if (isInserting) {
      context.missing(_avatarColorMeta);
    }
    if (data.containsKey('avatar_icon')) {
      context.handle(
          _avatarIconMeta,
          avatarIcon.isAcceptableOrUnknown(
              data['avatar_icon']!, _avatarIconMeta));
    } else if (isInserting) {
      context.missing(_avatarIconMeta);
    }
    if (data.containsKey('pin_hash')) {
      context.handle(_pinHashMeta,
          pinHash.isAcceptableOrUnknown(data['pin_hash']!, _pinHashMeta));
    } else if (isInserting) {
      context.missing(_pinHashMeta);
    }
    if (data.containsKey('pin_salt')) {
      context.handle(_pinSaltMeta,
          pinSalt.isAcceptableOrUnknown(data['pin_salt']!, _pinSaltMeta));
    } else if (isInserting) {
      context.missing(_pinSaltMeta);
    }
    if (data.containsKey('total_points')) {
      context.handle(
          _totalPointsMeta,
          totalPoints.isAcceptableOrUnknown(
              data['total_points']!, _totalPointsMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    }
    if (data.containsKey('is_archived')) {
      context.handle(
          _isArchivedMeta,
          isArchived.isAcceptableOrUnknown(
              data['is_archived']!, _isArchivedMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Member map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Member(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      name: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}name'])!,
      avatarColor: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}avatar_color'])!,
      avatarIcon: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}avatar_icon'])!,
      pinHash: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}pin_hash'])!,
      pinSalt: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}pin_salt'])!,
      role: $MembersTable.$converterrole.fromSql(attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}role'])!),
      totalPoints: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}total_points'])!,
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
      isArchived: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_archived'])!,
    );
  }

  @override
  $MembersTable createAlias(String alias) {
    return $MembersTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<MemberRole, String, String> $converterrole =
      const EnumNameConverter<MemberRole>(MemberRole.values);
}

class Member extends DataClass implements Insertable<Member> {
  final String id;
  final String name;
  final int avatarColor;
  final String avatarIcon;
  final String pinHash;
  final String pinSalt;
  final MemberRole role;

  /// Denormalized cache, recomputed by StreakBadgeService whenever this
  /// member's prayer records or qaza completions change — kept here so
  /// Family Portal / status bar reads are O(1) without re-aggregating
  /// history on every render.
  final int totalPoints;
  final DateTime createdAt;

  /// Soft-delete flag, preserves FK integrity for historical prayer records
  /// and reports even after a member is removed from the active roster.
  final bool isArchived;
  const Member(
      {required this.id,
      required this.name,
      required this.avatarColor,
      required this.avatarIcon,
      required this.pinHash,
      required this.pinSalt,
      required this.role,
      required this.totalPoints,
      required this.createdAt,
      required this.isArchived});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    map['avatar_color'] = Variable<int>(avatarColor);
    map['avatar_icon'] = Variable<String>(avatarIcon);
    map['pin_hash'] = Variable<String>(pinHash);
    map['pin_salt'] = Variable<String>(pinSalt);
    {
      map['role'] = Variable<String>($MembersTable.$converterrole.toSql(role));
    }
    map['total_points'] = Variable<int>(totalPoints);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['is_archived'] = Variable<bool>(isArchived);
    return map;
  }

  MembersCompanion toCompanion(bool nullToAbsent) {
    return MembersCompanion(
      id: Value(id),
      name: Value(name),
      avatarColor: Value(avatarColor),
      avatarIcon: Value(avatarIcon),
      pinHash: Value(pinHash),
      pinSalt: Value(pinSalt),
      role: Value(role),
      totalPoints: Value(totalPoints),
      createdAt: Value(createdAt),
      isArchived: Value(isArchived),
    );
  }

  factory Member.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Member(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      avatarColor: serializer.fromJson<int>(json['avatarColor']),
      avatarIcon: serializer.fromJson<String>(json['avatarIcon']),
      pinHash: serializer.fromJson<String>(json['pinHash']),
      pinSalt: serializer.fromJson<String>(json['pinSalt']),
      role: $MembersTable.$converterrole
          .fromJson(serializer.fromJson<String>(json['role'])),
      totalPoints: serializer.fromJson<int>(json['totalPoints']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      isArchived: serializer.fromJson<bool>(json['isArchived']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'avatarColor': serializer.toJson<int>(avatarColor),
      'avatarIcon': serializer.toJson<String>(avatarIcon),
      'pinHash': serializer.toJson<String>(pinHash),
      'pinSalt': serializer.toJson<String>(pinSalt),
      'role':
          serializer.toJson<String>($MembersTable.$converterrole.toJson(role)),
      'totalPoints': serializer.toJson<int>(totalPoints),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'isArchived': serializer.toJson<bool>(isArchived),
    };
  }

  Member copyWith(
          {String? id,
          String? name,
          int? avatarColor,
          String? avatarIcon,
          String? pinHash,
          String? pinSalt,
          MemberRole? role,
          int? totalPoints,
          DateTime? createdAt,
          bool? isArchived}) =>
      Member(
        id: id ?? this.id,
        name: name ?? this.name,
        avatarColor: avatarColor ?? this.avatarColor,
        avatarIcon: avatarIcon ?? this.avatarIcon,
        pinHash: pinHash ?? this.pinHash,
        pinSalt: pinSalt ?? this.pinSalt,
        role: role ?? this.role,
        totalPoints: totalPoints ?? this.totalPoints,
        createdAt: createdAt ?? this.createdAt,
        isArchived: isArchived ?? this.isArchived,
      );
  Member copyWithCompanion(MembersCompanion data) {
    return Member(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      avatarColor:
          data.avatarColor.present ? data.avatarColor.value : this.avatarColor,
      avatarIcon:
          data.avatarIcon.present ? data.avatarIcon.value : this.avatarIcon,
      pinHash: data.pinHash.present ? data.pinHash.value : this.pinHash,
      pinSalt: data.pinSalt.present ? data.pinSalt.value : this.pinSalt,
      role: data.role.present ? data.role.value : this.role,
      totalPoints:
          data.totalPoints.present ? data.totalPoints.value : this.totalPoints,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      isArchived:
          data.isArchived.present ? data.isArchived.value : this.isArchived,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Member(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('avatarColor: $avatarColor, ')
          ..write('avatarIcon: $avatarIcon, ')
          ..write('pinHash: $pinHash, ')
          ..write('pinSalt: $pinSalt, ')
          ..write('role: $role, ')
          ..write('totalPoints: $totalPoints, ')
          ..write('createdAt: $createdAt, ')
          ..write('isArchived: $isArchived')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name, avatarColor, avatarIcon, pinHash,
      pinSalt, role, totalPoints, createdAt, isArchived);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Member &&
          other.id == this.id &&
          other.name == this.name &&
          other.avatarColor == this.avatarColor &&
          other.avatarIcon == this.avatarIcon &&
          other.pinHash == this.pinHash &&
          other.pinSalt == this.pinSalt &&
          other.role == this.role &&
          other.totalPoints == this.totalPoints &&
          other.createdAt == this.createdAt &&
          other.isArchived == this.isArchived);
}

class MembersCompanion extends UpdateCompanion<Member> {
  final Value<String> id;
  final Value<String> name;
  final Value<int> avatarColor;
  final Value<String> avatarIcon;
  final Value<String> pinHash;
  final Value<String> pinSalt;
  final Value<MemberRole> role;
  final Value<int> totalPoints;
  final Value<DateTime> createdAt;
  final Value<bool> isArchived;
  final Value<int> rowid;
  const MembersCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.avatarColor = const Value.absent(),
    this.avatarIcon = const Value.absent(),
    this.pinHash = const Value.absent(),
    this.pinSalt = const Value.absent(),
    this.role = const Value.absent(),
    this.totalPoints = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.isArchived = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  MembersCompanion.insert({
    required String id,
    required String name,
    required int avatarColor,
    required String avatarIcon,
    required String pinHash,
    required String pinSalt,
    required MemberRole role,
    this.totalPoints = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.isArchived = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        name = Value(name),
        avatarColor = Value(avatarColor),
        avatarIcon = Value(avatarIcon),
        pinHash = Value(pinHash),
        pinSalt = Value(pinSalt),
        role = Value(role);
  static Insertable<Member> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<int>? avatarColor,
    Expression<String>? avatarIcon,
    Expression<String>? pinHash,
    Expression<String>? pinSalt,
    Expression<String>? role,
    Expression<int>? totalPoints,
    Expression<DateTime>? createdAt,
    Expression<bool>? isArchived,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (avatarColor != null) 'avatar_color': avatarColor,
      if (avatarIcon != null) 'avatar_icon': avatarIcon,
      if (pinHash != null) 'pin_hash': pinHash,
      if (pinSalt != null) 'pin_salt': pinSalt,
      if (role != null) 'role': role,
      if (totalPoints != null) 'total_points': totalPoints,
      if (createdAt != null) 'created_at': createdAt,
      if (isArchived != null) 'is_archived': isArchived,
      if (rowid != null) 'rowid': rowid,
    });
  }

  MembersCompanion copyWith(
      {Value<String>? id,
      Value<String>? name,
      Value<int>? avatarColor,
      Value<String>? avatarIcon,
      Value<String>? pinHash,
      Value<String>? pinSalt,
      Value<MemberRole>? role,
      Value<int>? totalPoints,
      Value<DateTime>? createdAt,
      Value<bool>? isArchived,
      Value<int>? rowid}) {
    return MembersCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      avatarColor: avatarColor ?? this.avatarColor,
      avatarIcon: avatarIcon ?? this.avatarIcon,
      pinHash: pinHash ?? this.pinHash,
      pinSalt: pinSalt ?? this.pinSalt,
      role: role ?? this.role,
      totalPoints: totalPoints ?? this.totalPoints,
      createdAt: createdAt ?? this.createdAt,
      isArchived: isArchived ?? this.isArchived,
      rowid: rowid ?? this.rowid,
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
    if (avatarColor.present) {
      map['avatar_color'] = Variable<int>(avatarColor.value);
    }
    if (avatarIcon.present) {
      map['avatar_icon'] = Variable<String>(avatarIcon.value);
    }
    if (pinHash.present) {
      map['pin_hash'] = Variable<String>(pinHash.value);
    }
    if (pinSalt.present) {
      map['pin_salt'] = Variable<String>(pinSalt.value);
    }
    if (role.present) {
      map['role'] =
          Variable<String>($MembersTable.$converterrole.toSql(role.value));
    }
    if (totalPoints.present) {
      map['total_points'] = Variable<int>(totalPoints.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (isArchived.present) {
      map['is_archived'] = Variable<bool>(isArchived.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MembersCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('avatarColor: $avatarColor, ')
          ..write('avatarIcon: $avatarIcon, ')
          ..write('pinHash: $pinHash, ')
          ..write('pinSalt: $pinSalt, ')
          ..write('role: $role, ')
          ..write('totalPoints: $totalPoints, ')
          ..write('createdAt: $createdAt, ')
          ..write('isArchived: $isArchived, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $MemberBadgesTable extends MemberBadges
    with TableInfo<$MemberBadgesTable, MemberBadge> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MemberBadgesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _memberIdMeta =
      const VerificationMeta('memberId');
  @override
  late final GeneratedColumn<String> memberId = GeneratedColumn<String>(
      'member_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES members (id)'));
  static const VerificationMeta _badgeKeyMeta =
      const VerificationMeta('badgeKey');
  @override
  late final GeneratedColumn<String> badgeKey = GeneratedColumn<String>(
      'badge_key', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _earnedAtMeta =
      const VerificationMeta('earnedAt');
  @override
  late final GeneratedColumn<DateTime> earnedAt = GeneratedColumn<DateTime>(
      'earned_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: currentDateAndTime);
  @override
  List<GeneratedColumn> get $columns => [id, memberId, badgeKey, earnedAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'member_badges';
  @override
  VerificationContext validateIntegrity(Insertable<MemberBadge> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('member_id')) {
      context.handle(_memberIdMeta,
          memberId.isAcceptableOrUnknown(data['member_id']!, _memberIdMeta));
    } else if (isInserting) {
      context.missing(_memberIdMeta);
    }
    if (data.containsKey('badge_key')) {
      context.handle(_badgeKeyMeta,
          badgeKey.isAcceptableOrUnknown(data['badge_key']!, _badgeKeyMeta));
    } else if (isInserting) {
      context.missing(_badgeKeyMeta);
    }
    if (data.containsKey('earned_at')) {
      context.handle(_earnedAtMeta,
          earnedAt.isAcceptableOrUnknown(data['earned_at']!, _earnedAtMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
        {memberId, badgeKey},
      ];
  @override
  MemberBadge map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MemberBadge(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      memberId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}member_id'])!,
      badgeKey: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}badge_key'])!,
      earnedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}earned_at'])!,
    );
  }

  @override
  $MemberBadgesTable createAlias(String alias) {
    return $MemberBadgesTable(attachedDatabase, alias);
  }
}

class MemberBadge extends DataClass implements Insertable<MemberBadge> {
  final int id;
  final String memberId;
  final String badgeKey;
  final DateTime earnedAt;
  const MemberBadge(
      {required this.id,
      required this.memberId,
      required this.badgeKey,
      required this.earnedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['member_id'] = Variable<String>(memberId);
    map['badge_key'] = Variable<String>(badgeKey);
    map['earned_at'] = Variable<DateTime>(earnedAt);
    return map;
  }

  MemberBadgesCompanion toCompanion(bool nullToAbsent) {
    return MemberBadgesCompanion(
      id: Value(id),
      memberId: Value(memberId),
      badgeKey: Value(badgeKey),
      earnedAt: Value(earnedAt),
    );
  }

  factory MemberBadge.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MemberBadge(
      id: serializer.fromJson<int>(json['id']),
      memberId: serializer.fromJson<String>(json['memberId']),
      badgeKey: serializer.fromJson<String>(json['badgeKey']),
      earnedAt: serializer.fromJson<DateTime>(json['earnedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'memberId': serializer.toJson<String>(memberId),
      'badgeKey': serializer.toJson<String>(badgeKey),
      'earnedAt': serializer.toJson<DateTime>(earnedAt),
    };
  }

  MemberBadge copyWith(
          {int? id, String? memberId, String? badgeKey, DateTime? earnedAt}) =>
      MemberBadge(
        id: id ?? this.id,
        memberId: memberId ?? this.memberId,
        badgeKey: badgeKey ?? this.badgeKey,
        earnedAt: earnedAt ?? this.earnedAt,
      );
  MemberBadge copyWithCompanion(MemberBadgesCompanion data) {
    return MemberBadge(
      id: data.id.present ? data.id.value : this.id,
      memberId: data.memberId.present ? data.memberId.value : this.memberId,
      badgeKey: data.badgeKey.present ? data.badgeKey.value : this.badgeKey,
      earnedAt: data.earnedAt.present ? data.earnedAt.value : this.earnedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MemberBadge(')
          ..write('id: $id, ')
          ..write('memberId: $memberId, ')
          ..write('badgeKey: $badgeKey, ')
          ..write('earnedAt: $earnedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, memberId, badgeKey, earnedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MemberBadge &&
          other.id == this.id &&
          other.memberId == this.memberId &&
          other.badgeKey == this.badgeKey &&
          other.earnedAt == this.earnedAt);
}

class MemberBadgesCompanion extends UpdateCompanion<MemberBadge> {
  final Value<int> id;
  final Value<String> memberId;
  final Value<String> badgeKey;
  final Value<DateTime> earnedAt;
  const MemberBadgesCompanion({
    this.id = const Value.absent(),
    this.memberId = const Value.absent(),
    this.badgeKey = const Value.absent(),
    this.earnedAt = const Value.absent(),
  });
  MemberBadgesCompanion.insert({
    this.id = const Value.absent(),
    required String memberId,
    required String badgeKey,
    this.earnedAt = const Value.absent(),
  })  : memberId = Value(memberId),
        badgeKey = Value(badgeKey);
  static Insertable<MemberBadge> custom({
    Expression<int>? id,
    Expression<String>? memberId,
    Expression<String>? badgeKey,
    Expression<DateTime>? earnedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (memberId != null) 'member_id': memberId,
      if (badgeKey != null) 'badge_key': badgeKey,
      if (earnedAt != null) 'earned_at': earnedAt,
    });
  }

  MemberBadgesCompanion copyWith(
      {Value<int>? id,
      Value<String>? memberId,
      Value<String>? badgeKey,
      Value<DateTime>? earnedAt}) {
    return MemberBadgesCompanion(
      id: id ?? this.id,
      memberId: memberId ?? this.memberId,
      badgeKey: badgeKey ?? this.badgeKey,
      earnedAt: earnedAt ?? this.earnedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (memberId.present) {
      map['member_id'] = Variable<String>(memberId.value);
    }
    if (badgeKey.present) {
      map['badge_key'] = Variable<String>(badgeKey.value);
    }
    if (earnedAt.present) {
      map['earned_at'] = Variable<DateTime>(earnedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MemberBadgesCompanion(')
          ..write('id: $id, ')
          ..write('memberId: $memberId, ')
          ..write('badgeKey: $badgeKey, ')
          ..write('earnedAt: $earnedAt')
          ..write(')'))
        .toString();
  }
}

class $DailyPrayerRecordsTable extends DailyPrayerRecords
    with TableInfo<$DailyPrayerRecordsTable, DailyPrayerRecord> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DailyPrayerRecordsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _memberIdMeta =
      const VerificationMeta('memberId');
  @override
  late final GeneratedColumn<String> memberId = GeneratedColumn<String>(
      'member_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES members (id)'));
  static const VerificationMeta _prayerDateMeta =
      const VerificationMeta('prayerDate');
  @override
  late final GeneratedColumn<DateTime> prayerDate = GeneratedColumn<DateTime>(
      'prayer_date', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  @override
  late final GeneratedColumnWithTypeConverter<PrayerType, String> prayerType =
      GeneratedColumn<String>('prayer_type', aliasedName, false,
              type: DriftSqlType.string, requiredDuringInsert: true)
          .withConverter<PrayerType>(
              $DailyPrayerRecordsTable.$converterprayerType);
  @override
  late final GeneratedColumnWithTypeConverter<PrayerStatus, String> status =
      GeneratedColumn<String>('status', aliasedName, false,
              type: DriftSqlType.string, requiredDuringInsert: true)
          .withConverter<PrayerStatus>(
              $DailyPrayerRecordsTable.$converterstatus);
  static const VerificationMeta _recordedAtMeta =
      const VerificationMeta('recordedAt');
  @override
  late final GeneratedColumn<DateTime> recordedAt = GeneratedColumn<DateTime>(
      'recorded_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: currentDateAndTime);
  static const VerificationMeta _autoRecordedMeta =
      const VerificationMeta('autoRecorded');
  @override
  late final GeneratedColumn<bool> autoRecorded = GeneratedColumn<bool>(
      'auto_recorded', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("auto_recorded" IN (0, 1))'),
      defaultValue: const Constant(false));
  @override
  List<GeneratedColumn> get $columns =>
      [id, memberId, prayerDate, prayerType, status, recordedAt, autoRecorded];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'daily_prayer_records';
  @override
  VerificationContext validateIntegrity(Insertable<DailyPrayerRecord> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('member_id')) {
      context.handle(_memberIdMeta,
          memberId.isAcceptableOrUnknown(data['member_id']!, _memberIdMeta));
    } else if (isInserting) {
      context.missing(_memberIdMeta);
    }
    if (data.containsKey('prayer_date')) {
      context.handle(
          _prayerDateMeta,
          prayerDate.isAcceptableOrUnknown(
              data['prayer_date']!, _prayerDateMeta));
    } else if (isInserting) {
      context.missing(_prayerDateMeta);
    }
    if (data.containsKey('recorded_at')) {
      context.handle(
          _recordedAtMeta,
          recordedAt.isAcceptableOrUnknown(
              data['recorded_at']!, _recordedAtMeta));
    }
    if (data.containsKey('auto_recorded')) {
      context.handle(
          _autoRecordedMeta,
          autoRecorded.isAcceptableOrUnknown(
              data['auto_recorded']!, _autoRecordedMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
        {memberId, prayerDate, prayerType},
      ];
  @override
  DailyPrayerRecord map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DailyPrayerRecord(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      memberId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}member_id'])!,
      prayerDate: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}prayer_date'])!,
      prayerType: $DailyPrayerRecordsTable.$converterprayerType.fromSql(
          attachedDatabase.typeMapping.read(
              DriftSqlType.string, data['${effectivePrefix}prayer_type'])!),
      status: $DailyPrayerRecordsTable.$converterstatus.fromSql(attachedDatabase
          .typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}status'])!),
      recordedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}recorded_at'])!,
      autoRecorded: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}auto_recorded'])!,
    );
  }

  @override
  $DailyPrayerRecordsTable createAlias(String alias) {
    return $DailyPrayerRecordsTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<PrayerType, String, String> $converterprayerType =
      const EnumNameConverter<PrayerType>(PrayerType.values);
  static JsonTypeConverter2<PrayerStatus, String, String> $converterstatus =
      const EnumNameConverter<PrayerStatus>(PrayerStatus.values);
}

class DailyPrayerRecord extends DataClass
    implements Insertable<DailyPrayerRecord> {
  final int id;
  final String memberId;

  /// Date-only, normalized to the household timezone's midnight (see
  /// PrayerDayUtils.dateOnly). Never a "today, not yet marked" placeholder
  /// row — absence of a row is what "not yet recorded" means.
  final DateTime prayerDate;
  final PrayerType prayerType;
  final PrayerStatus status;
  final DateTime recordedAt;

  /// True if this row was written by the automatic qaza backfill rather
  /// than a user tapping an action button.
  final bool autoRecorded;
  const DailyPrayerRecord(
      {required this.id,
      required this.memberId,
      required this.prayerDate,
      required this.prayerType,
      required this.status,
      required this.recordedAt,
      required this.autoRecorded});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['member_id'] = Variable<String>(memberId);
    map['prayer_date'] = Variable<DateTime>(prayerDate);
    {
      map['prayer_type'] = Variable<String>(
          $DailyPrayerRecordsTable.$converterprayerType.toSql(prayerType));
    }
    {
      map['status'] = Variable<String>(
          $DailyPrayerRecordsTable.$converterstatus.toSql(status));
    }
    map['recorded_at'] = Variable<DateTime>(recordedAt);
    map['auto_recorded'] = Variable<bool>(autoRecorded);
    return map;
  }

  DailyPrayerRecordsCompanion toCompanion(bool nullToAbsent) {
    return DailyPrayerRecordsCompanion(
      id: Value(id),
      memberId: Value(memberId),
      prayerDate: Value(prayerDate),
      prayerType: Value(prayerType),
      status: Value(status),
      recordedAt: Value(recordedAt),
      autoRecorded: Value(autoRecorded),
    );
  }

  factory DailyPrayerRecord.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DailyPrayerRecord(
      id: serializer.fromJson<int>(json['id']),
      memberId: serializer.fromJson<String>(json['memberId']),
      prayerDate: serializer.fromJson<DateTime>(json['prayerDate']),
      prayerType: $DailyPrayerRecordsTable.$converterprayerType
          .fromJson(serializer.fromJson<String>(json['prayerType'])),
      status: $DailyPrayerRecordsTable.$converterstatus
          .fromJson(serializer.fromJson<String>(json['status'])),
      recordedAt: serializer.fromJson<DateTime>(json['recordedAt']),
      autoRecorded: serializer.fromJson<bool>(json['autoRecorded']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'memberId': serializer.toJson<String>(memberId),
      'prayerDate': serializer.toJson<DateTime>(prayerDate),
      'prayerType': serializer.toJson<String>(
          $DailyPrayerRecordsTable.$converterprayerType.toJson(prayerType)),
      'status': serializer.toJson<String>(
          $DailyPrayerRecordsTable.$converterstatus.toJson(status)),
      'recordedAt': serializer.toJson<DateTime>(recordedAt),
      'autoRecorded': serializer.toJson<bool>(autoRecorded),
    };
  }

  DailyPrayerRecord copyWith(
          {int? id,
          String? memberId,
          DateTime? prayerDate,
          PrayerType? prayerType,
          PrayerStatus? status,
          DateTime? recordedAt,
          bool? autoRecorded}) =>
      DailyPrayerRecord(
        id: id ?? this.id,
        memberId: memberId ?? this.memberId,
        prayerDate: prayerDate ?? this.prayerDate,
        prayerType: prayerType ?? this.prayerType,
        status: status ?? this.status,
        recordedAt: recordedAt ?? this.recordedAt,
        autoRecorded: autoRecorded ?? this.autoRecorded,
      );
  DailyPrayerRecord copyWithCompanion(DailyPrayerRecordsCompanion data) {
    return DailyPrayerRecord(
      id: data.id.present ? data.id.value : this.id,
      memberId: data.memberId.present ? data.memberId.value : this.memberId,
      prayerDate:
          data.prayerDate.present ? data.prayerDate.value : this.prayerDate,
      prayerType:
          data.prayerType.present ? data.prayerType.value : this.prayerType,
      status: data.status.present ? data.status.value : this.status,
      recordedAt:
          data.recordedAt.present ? data.recordedAt.value : this.recordedAt,
      autoRecorded: data.autoRecorded.present
          ? data.autoRecorded.value
          : this.autoRecorded,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DailyPrayerRecord(')
          ..write('id: $id, ')
          ..write('memberId: $memberId, ')
          ..write('prayerDate: $prayerDate, ')
          ..write('prayerType: $prayerType, ')
          ..write('status: $status, ')
          ..write('recordedAt: $recordedAt, ')
          ..write('autoRecorded: $autoRecorded')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id, memberId, prayerDate, prayerType, status, recordedAt, autoRecorded);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DailyPrayerRecord &&
          other.id == this.id &&
          other.memberId == this.memberId &&
          other.prayerDate == this.prayerDate &&
          other.prayerType == this.prayerType &&
          other.status == this.status &&
          other.recordedAt == this.recordedAt &&
          other.autoRecorded == this.autoRecorded);
}

class DailyPrayerRecordsCompanion extends UpdateCompanion<DailyPrayerRecord> {
  final Value<int> id;
  final Value<String> memberId;
  final Value<DateTime> prayerDate;
  final Value<PrayerType> prayerType;
  final Value<PrayerStatus> status;
  final Value<DateTime> recordedAt;
  final Value<bool> autoRecorded;
  const DailyPrayerRecordsCompanion({
    this.id = const Value.absent(),
    this.memberId = const Value.absent(),
    this.prayerDate = const Value.absent(),
    this.prayerType = const Value.absent(),
    this.status = const Value.absent(),
    this.recordedAt = const Value.absent(),
    this.autoRecorded = const Value.absent(),
  });
  DailyPrayerRecordsCompanion.insert({
    this.id = const Value.absent(),
    required String memberId,
    required DateTime prayerDate,
    required PrayerType prayerType,
    required PrayerStatus status,
    this.recordedAt = const Value.absent(),
    this.autoRecorded = const Value.absent(),
  })  : memberId = Value(memberId),
        prayerDate = Value(prayerDate),
        prayerType = Value(prayerType),
        status = Value(status);
  static Insertable<DailyPrayerRecord> custom({
    Expression<int>? id,
    Expression<String>? memberId,
    Expression<DateTime>? prayerDate,
    Expression<String>? prayerType,
    Expression<String>? status,
    Expression<DateTime>? recordedAt,
    Expression<bool>? autoRecorded,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (memberId != null) 'member_id': memberId,
      if (prayerDate != null) 'prayer_date': prayerDate,
      if (prayerType != null) 'prayer_type': prayerType,
      if (status != null) 'status': status,
      if (recordedAt != null) 'recorded_at': recordedAt,
      if (autoRecorded != null) 'auto_recorded': autoRecorded,
    });
  }

  DailyPrayerRecordsCompanion copyWith(
      {Value<int>? id,
      Value<String>? memberId,
      Value<DateTime>? prayerDate,
      Value<PrayerType>? prayerType,
      Value<PrayerStatus>? status,
      Value<DateTime>? recordedAt,
      Value<bool>? autoRecorded}) {
    return DailyPrayerRecordsCompanion(
      id: id ?? this.id,
      memberId: memberId ?? this.memberId,
      prayerDate: prayerDate ?? this.prayerDate,
      prayerType: prayerType ?? this.prayerType,
      status: status ?? this.status,
      recordedAt: recordedAt ?? this.recordedAt,
      autoRecorded: autoRecorded ?? this.autoRecorded,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (memberId.present) {
      map['member_id'] = Variable<String>(memberId.value);
    }
    if (prayerDate.present) {
      map['prayer_date'] = Variable<DateTime>(prayerDate.value);
    }
    if (prayerType.present) {
      map['prayer_type'] = Variable<String>($DailyPrayerRecordsTable
          .$converterprayerType
          .toSql(prayerType.value));
    }
    if (status.present) {
      map['status'] = Variable<String>(
          $DailyPrayerRecordsTable.$converterstatus.toSql(status.value));
    }
    if (recordedAt.present) {
      map['recorded_at'] = Variable<DateTime>(recordedAt.value);
    }
    if (autoRecorded.present) {
      map['auto_recorded'] = Variable<bool>(autoRecorded.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DailyPrayerRecordsCompanion(')
          ..write('id: $id, ')
          ..write('memberId: $memberId, ')
          ..write('prayerDate: $prayerDate, ')
          ..write('prayerType: $prayerType, ')
          ..write('status: $status, ')
          ..write('recordedAt: $recordedAt, ')
          ..write('autoRecorded: $autoRecorded')
          ..write(')'))
        .toString();
  }
}

class $QazaCompletionEventsTable extends QazaCompletionEvents
    with TableInfo<$QazaCompletionEventsTable, QazaCompletionEvent> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $QazaCompletionEventsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _memberIdMeta =
      const VerificationMeta('memberId');
  @override
  late final GeneratedColumn<String> memberId = GeneratedColumn<String>(
      'member_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES members (id)'));
  @override
  late final GeneratedColumnWithTypeConverter<PrayerType, String> prayerType =
      GeneratedColumn<String>('prayer_type', aliasedName, false,
              type: DriftSqlType.string, requiredDuringInsert: true)
          .withConverter<PrayerType>(
              $QazaCompletionEventsTable.$converterprayerType);
  static const VerificationMeta _completedAtMeta =
      const VerificationMeta('completedAt');
  @override
  late final GeneratedColumn<DateTime> completedAt = GeneratedColumn<DateTime>(
      'completed_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: currentDateAndTime);
  static const VerificationMeta _sourceDailyRecordIdMeta =
      const VerificationMeta('sourceDailyRecordId');
  @override
  late final GeneratedColumn<int> sourceDailyRecordId = GeneratedColumn<int>(
      'source_daily_record_id', aliasedName, true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES daily_prayer_records (id)'));
  @override
  List<GeneratedColumn> get $columns =>
      [id, memberId, prayerType, completedAt, sourceDailyRecordId];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'qaza_completion_events';
  @override
  VerificationContext validateIntegrity(
      Insertable<QazaCompletionEvent> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('member_id')) {
      context.handle(_memberIdMeta,
          memberId.isAcceptableOrUnknown(data['member_id']!, _memberIdMeta));
    } else if (isInserting) {
      context.missing(_memberIdMeta);
    }
    if (data.containsKey('completed_at')) {
      context.handle(
          _completedAtMeta,
          completedAt.isAcceptableOrUnknown(
              data['completed_at']!, _completedAtMeta));
    }
    if (data.containsKey('source_daily_record_id')) {
      context.handle(
          _sourceDailyRecordIdMeta,
          sourceDailyRecordId.isAcceptableOrUnknown(
              data['source_daily_record_id']!, _sourceDailyRecordIdMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  QazaCompletionEvent map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return QazaCompletionEvent(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      memberId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}member_id'])!,
      prayerType: $QazaCompletionEventsTable.$converterprayerType.fromSql(
          attachedDatabase.typeMapping.read(
              DriftSqlType.string, data['${effectivePrefix}prayer_type'])!),
      completedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}completed_at'])!,
      sourceDailyRecordId: attachedDatabase.typeMapping.read(
          DriftSqlType.int, data['${effectivePrefix}source_daily_record_id']),
    );
  }

  @override
  $QazaCompletionEventsTable createAlias(String alias) {
    return $QazaCompletionEventsTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<PrayerType, String, String> $converterprayerType =
      const EnumNameConverter<PrayerType>(PrayerType.values);
}

class QazaCompletionEvent extends DataClass
    implements Insertable<QazaCompletionEvent> {
  final int id;
  final String memberId;
  final PrayerType prayerType;
  final DateTime completedAt;

  /// Reserved for a future UI that lets a user pick which specific missed
  /// day they're clearing; V1's Qaza Manager clears oldest-first implicitly
  /// via the derived-count formula, so this is unused but kept nullable.
  final int? sourceDailyRecordId;
  const QazaCompletionEvent(
      {required this.id,
      required this.memberId,
      required this.prayerType,
      required this.completedAt,
      this.sourceDailyRecordId});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['member_id'] = Variable<String>(memberId);
    {
      map['prayer_type'] = Variable<String>(
          $QazaCompletionEventsTable.$converterprayerType.toSql(prayerType));
    }
    map['completed_at'] = Variable<DateTime>(completedAt);
    if (!nullToAbsent || sourceDailyRecordId != null) {
      map['source_daily_record_id'] = Variable<int>(sourceDailyRecordId);
    }
    return map;
  }

  QazaCompletionEventsCompanion toCompanion(bool nullToAbsent) {
    return QazaCompletionEventsCompanion(
      id: Value(id),
      memberId: Value(memberId),
      prayerType: Value(prayerType),
      completedAt: Value(completedAt),
      sourceDailyRecordId: sourceDailyRecordId == null && nullToAbsent
          ? const Value.absent()
          : Value(sourceDailyRecordId),
    );
  }

  factory QazaCompletionEvent.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return QazaCompletionEvent(
      id: serializer.fromJson<int>(json['id']),
      memberId: serializer.fromJson<String>(json['memberId']),
      prayerType: $QazaCompletionEventsTable.$converterprayerType
          .fromJson(serializer.fromJson<String>(json['prayerType'])),
      completedAt: serializer.fromJson<DateTime>(json['completedAt']),
      sourceDailyRecordId:
          serializer.fromJson<int?>(json['sourceDailyRecordId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'memberId': serializer.toJson<String>(memberId),
      'prayerType': serializer.toJson<String>(
          $QazaCompletionEventsTable.$converterprayerType.toJson(prayerType)),
      'completedAt': serializer.toJson<DateTime>(completedAt),
      'sourceDailyRecordId': serializer.toJson<int?>(sourceDailyRecordId),
    };
  }

  QazaCompletionEvent copyWith(
          {int? id,
          String? memberId,
          PrayerType? prayerType,
          DateTime? completedAt,
          Value<int?> sourceDailyRecordId = const Value.absent()}) =>
      QazaCompletionEvent(
        id: id ?? this.id,
        memberId: memberId ?? this.memberId,
        prayerType: prayerType ?? this.prayerType,
        completedAt: completedAt ?? this.completedAt,
        sourceDailyRecordId: sourceDailyRecordId.present
            ? sourceDailyRecordId.value
            : this.sourceDailyRecordId,
      );
  QazaCompletionEvent copyWithCompanion(QazaCompletionEventsCompanion data) {
    return QazaCompletionEvent(
      id: data.id.present ? data.id.value : this.id,
      memberId: data.memberId.present ? data.memberId.value : this.memberId,
      prayerType:
          data.prayerType.present ? data.prayerType.value : this.prayerType,
      completedAt:
          data.completedAt.present ? data.completedAt.value : this.completedAt,
      sourceDailyRecordId: data.sourceDailyRecordId.present
          ? data.sourceDailyRecordId.value
          : this.sourceDailyRecordId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('QazaCompletionEvent(')
          ..write('id: $id, ')
          ..write('memberId: $memberId, ')
          ..write('prayerType: $prayerType, ')
          ..write('completedAt: $completedAt, ')
          ..write('sourceDailyRecordId: $sourceDailyRecordId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, memberId, prayerType, completedAt, sourceDailyRecordId);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is QazaCompletionEvent &&
          other.id == this.id &&
          other.memberId == this.memberId &&
          other.prayerType == this.prayerType &&
          other.completedAt == this.completedAt &&
          other.sourceDailyRecordId == this.sourceDailyRecordId);
}

class QazaCompletionEventsCompanion
    extends UpdateCompanion<QazaCompletionEvent> {
  final Value<int> id;
  final Value<String> memberId;
  final Value<PrayerType> prayerType;
  final Value<DateTime> completedAt;
  final Value<int?> sourceDailyRecordId;
  const QazaCompletionEventsCompanion({
    this.id = const Value.absent(),
    this.memberId = const Value.absent(),
    this.prayerType = const Value.absent(),
    this.completedAt = const Value.absent(),
    this.sourceDailyRecordId = const Value.absent(),
  });
  QazaCompletionEventsCompanion.insert({
    this.id = const Value.absent(),
    required String memberId,
    required PrayerType prayerType,
    this.completedAt = const Value.absent(),
    this.sourceDailyRecordId = const Value.absent(),
  })  : memberId = Value(memberId),
        prayerType = Value(prayerType);
  static Insertable<QazaCompletionEvent> custom({
    Expression<int>? id,
    Expression<String>? memberId,
    Expression<String>? prayerType,
    Expression<DateTime>? completedAt,
    Expression<int>? sourceDailyRecordId,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (memberId != null) 'member_id': memberId,
      if (prayerType != null) 'prayer_type': prayerType,
      if (completedAt != null) 'completed_at': completedAt,
      if (sourceDailyRecordId != null)
        'source_daily_record_id': sourceDailyRecordId,
    });
  }

  QazaCompletionEventsCompanion copyWith(
      {Value<int>? id,
      Value<String>? memberId,
      Value<PrayerType>? prayerType,
      Value<DateTime>? completedAt,
      Value<int?>? sourceDailyRecordId}) {
    return QazaCompletionEventsCompanion(
      id: id ?? this.id,
      memberId: memberId ?? this.memberId,
      prayerType: prayerType ?? this.prayerType,
      completedAt: completedAt ?? this.completedAt,
      sourceDailyRecordId: sourceDailyRecordId ?? this.sourceDailyRecordId,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (memberId.present) {
      map['member_id'] = Variable<String>(memberId.value);
    }
    if (prayerType.present) {
      map['prayer_type'] = Variable<String>($QazaCompletionEventsTable
          .$converterprayerType
          .toSql(prayerType.value));
    }
    if (completedAt.present) {
      map['completed_at'] = Variable<DateTime>(completedAt.value);
    }
    if (sourceDailyRecordId.present) {
      map['source_daily_record_id'] = Variable<int>(sourceDailyRecordId.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('QazaCompletionEventsCompanion(')
          ..write('id: $id, ')
          ..write('memberId: $memberId, ')
          ..write('prayerType: $prayerType, ')
          ..write('completedAt: $completedAt, ')
          ..write('sourceDailyRecordId: $sourceDailyRecordId')
          ..write(')'))
        .toString();
  }
}

class $RewardsTable extends Rewards with TableInfo<$RewardsTable, Reward> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $RewardsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
      'name', aliasedName, false,
      additionalChecks:
          GeneratedColumn.checkTextLength(minTextLength: 1, maxTextLength: 60),
      type: DriftSqlType.string,
      requiredDuringInsert: true);
  static const VerificationMeta _descriptionMeta =
      const VerificationMeta('description');
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
      'description', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant(''));
  static const VerificationMeta _pointsThresholdMeta =
      const VerificationMeta('pointsThreshold');
  @override
  late final GeneratedColumn<int> pointsThreshold = GeneratedColumn<int>(
      'points_threshold', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _createdByMemberIdMeta =
      const VerificationMeta('createdByMemberId');
  @override
  late final GeneratedColumn<String> createdByMemberId =
      GeneratedColumn<String>('created_by_member_id', aliasedName, true,
          type: DriftSqlType.string,
          requiredDuringInsert: false,
          defaultConstraints:
              GeneratedColumn.constraintIsAlways('REFERENCES members (id)'));
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: currentDateAndTime);
  static const VerificationMeta _isActiveMeta =
      const VerificationMeta('isActive');
  @override
  late final GeneratedColumn<bool> isActive = GeneratedColumn<bool>(
      'is_active', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("is_active" IN (0, 1))'),
      defaultValue: const Constant(true));
  @override
  List<GeneratedColumn> get $columns => [
        id,
        name,
        description,
        pointsThreshold,
        createdByMemberId,
        createdAt,
        isActive
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'rewards';
  @override
  VerificationContext validateIntegrity(Insertable<Reward> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
          _nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('description')) {
      context.handle(
          _descriptionMeta,
          description.isAcceptableOrUnknown(
              data['description']!, _descriptionMeta));
    }
    if (data.containsKey('points_threshold')) {
      context.handle(
          _pointsThresholdMeta,
          pointsThreshold.isAcceptableOrUnknown(
              data['points_threshold']!, _pointsThresholdMeta));
    } else if (isInserting) {
      context.missing(_pointsThresholdMeta);
    }
    if (data.containsKey('created_by_member_id')) {
      context.handle(
          _createdByMemberIdMeta,
          createdByMemberId.isAcceptableOrUnknown(
              data['created_by_member_id']!, _createdByMemberIdMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    }
    if (data.containsKey('is_active')) {
      context.handle(_isActiveMeta,
          isActive.isAcceptableOrUnknown(data['is_active']!, _isActiveMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Reward map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Reward(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      name: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}name'])!,
      description: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}description'])!,
      pointsThreshold: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}points_threshold'])!,
      createdByMemberId: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}created_by_member_id']),
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
      isActive: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_active'])!,
    );
  }

  @override
  $RewardsTable createAlias(String alias) {
    return $RewardsTable(attachedDatabase, alias);
  }
}

class Reward extends DataClass implements Insertable<Reward> {
  final int id;
  final String name;
  final String description;
  final int pointsThreshold;
  final String? createdByMemberId;
  final DateTime createdAt;
  final bool isActive;
  const Reward(
      {required this.id,
      required this.name,
      required this.description,
      required this.pointsThreshold,
      this.createdByMemberId,
      required this.createdAt,
      required this.isActive});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['description'] = Variable<String>(description);
    map['points_threshold'] = Variable<int>(pointsThreshold);
    if (!nullToAbsent || createdByMemberId != null) {
      map['created_by_member_id'] = Variable<String>(createdByMemberId);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['is_active'] = Variable<bool>(isActive);
    return map;
  }

  RewardsCompanion toCompanion(bool nullToAbsent) {
    return RewardsCompanion(
      id: Value(id),
      name: Value(name),
      description: Value(description),
      pointsThreshold: Value(pointsThreshold),
      createdByMemberId: createdByMemberId == null && nullToAbsent
          ? const Value.absent()
          : Value(createdByMemberId),
      createdAt: Value(createdAt),
      isActive: Value(isActive),
    );
  }

  factory Reward.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Reward(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      description: serializer.fromJson<String>(json['description']),
      pointsThreshold: serializer.fromJson<int>(json['pointsThreshold']),
      createdByMemberId:
          serializer.fromJson<String?>(json['createdByMemberId']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      isActive: serializer.fromJson<bool>(json['isActive']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'description': serializer.toJson<String>(description),
      'pointsThreshold': serializer.toJson<int>(pointsThreshold),
      'createdByMemberId': serializer.toJson<String?>(createdByMemberId),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'isActive': serializer.toJson<bool>(isActive),
    };
  }

  Reward copyWith(
          {int? id,
          String? name,
          String? description,
          int? pointsThreshold,
          Value<String?> createdByMemberId = const Value.absent(),
          DateTime? createdAt,
          bool? isActive}) =>
      Reward(
        id: id ?? this.id,
        name: name ?? this.name,
        description: description ?? this.description,
        pointsThreshold: pointsThreshold ?? this.pointsThreshold,
        createdByMemberId: createdByMemberId.present
            ? createdByMemberId.value
            : this.createdByMemberId,
        createdAt: createdAt ?? this.createdAt,
        isActive: isActive ?? this.isActive,
      );
  Reward copyWithCompanion(RewardsCompanion data) {
    return Reward(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      description:
          data.description.present ? data.description.value : this.description,
      pointsThreshold: data.pointsThreshold.present
          ? data.pointsThreshold.value
          : this.pointsThreshold,
      createdByMemberId: data.createdByMemberId.present
          ? data.createdByMemberId.value
          : this.createdByMemberId,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      isActive: data.isActive.present ? data.isActive.value : this.isActive,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Reward(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('description: $description, ')
          ..write('pointsThreshold: $pointsThreshold, ')
          ..write('createdByMemberId: $createdByMemberId, ')
          ..write('createdAt: $createdAt, ')
          ..write('isActive: $isActive')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name, description, pointsThreshold,
      createdByMemberId, createdAt, isActive);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Reward &&
          other.id == this.id &&
          other.name == this.name &&
          other.description == this.description &&
          other.pointsThreshold == this.pointsThreshold &&
          other.createdByMemberId == this.createdByMemberId &&
          other.createdAt == this.createdAt &&
          other.isActive == this.isActive);
}

class RewardsCompanion extends UpdateCompanion<Reward> {
  final Value<int> id;
  final Value<String> name;
  final Value<String> description;
  final Value<int> pointsThreshold;
  final Value<String?> createdByMemberId;
  final Value<DateTime> createdAt;
  final Value<bool> isActive;
  const RewardsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.description = const Value.absent(),
    this.pointsThreshold = const Value.absent(),
    this.createdByMemberId = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.isActive = const Value.absent(),
  });
  RewardsCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    this.description = const Value.absent(),
    required int pointsThreshold,
    this.createdByMemberId = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.isActive = const Value.absent(),
  })  : name = Value(name),
        pointsThreshold = Value(pointsThreshold);
  static Insertable<Reward> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<String>? description,
    Expression<int>? pointsThreshold,
    Expression<String>? createdByMemberId,
    Expression<DateTime>? createdAt,
    Expression<bool>? isActive,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (description != null) 'description': description,
      if (pointsThreshold != null) 'points_threshold': pointsThreshold,
      if (createdByMemberId != null) 'created_by_member_id': createdByMemberId,
      if (createdAt != null) 'created_at': createdAt,
      if (isActive != null) 'is_active': isActive,
    });
  }

  RewardsCompanion copyWith(
      {Value<int>? id,
      Value<String>? name,
      Value<String>? description,
      Value<int>? pointsThreshold,
      Value<String?>? createdByMemberId,
      Value<DateTime>? createdAt,
      Value<bool>? isActive}) {
    return RewardsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      pointsThreshold: pointsThreshold ?? this.pointsThreshold,
      createdByMemberId: createdByMemberId ?? this.createdByMemberId,
      createdAt: createdAt ?? this.createdAt,
      isActive: isActive ?? this.isActive,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (pointsThreshold.present) {
      map['points_threshold'] = Variable<int>(pointsThreshold.value);
    }
    if (createdByMemberId.present) {
      map['created_by_member_id'] = Variable<String>(createdByMemberId.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (isActive.present) {
      map['is_active'] = Variable<bool>(isActive.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RewardsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('description: $description, ')
          ..write('pointsThreshold: $pointsThreshold, ')
          ..write('createdByMemberId: $createdByMemberId, ')
          ..write('createdAt: $createdAt, ')
          ..write('isActive: $isActive')
          ..write(')'))
        .toString();
  }
}

class $HouseholdSettingsTable extends HouseholdSettings
    with TableInfo<$HouseholdSettingsTable, HouseholdSetting> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $HouseholdSettingsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _cityIdMeta = const VerificationMeta('cityId');
  @override
  late final GeneratedColumn<String> cityId = GeneratedColumn<String>(
      'city_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _calculationMethodMeta =
      const VerificationMeta('calculationMethod');
  @override
  late final GeneratedColumn<String> calculationMethod =
      GeneratedColumn<String>('calculation_method', aliasedName, false,
          type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _madhabMeta = const VerificationMeta('madhab');
  @override
  late final GeneratedColumn<String> madhab = GeneratedColumn<String>(
      'madhab', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('hanafi'));
  static const VerificationMeta _masterPinHashMeta =
      const VerificationMeta('masterPinHash');
  @override
  late final GeneratedColumn<String> masterPinHash = GeneratedColumn<String>(
      'master_pin_hash', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _masterPinSaltMeta =
      const VerificationMeta('masterPinSalt');
  @override
  late final GeneratedColumn<String> masterPinSalt = GeneratedColumn<String>(
      'master_pin_salt', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _lastProcessedDateMeta =
      const VerificationMeta('lastProcessedDate');
  @override
  late final GeneratedColumn<DateTime> lastProcessedDate =
      GeneratedColumn<DateTime>('last_processed_date', aliasedName, true,
          type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _streakGraceMinutesMeta =
      const VerificationMeta('streakGraceMinutes');
  @override
  late final GeneratedColumn<int> streakGraceMinutes = GeneratedColumn<int>(
      'streak_grace_minutes', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  @override
  List<GeneratedColumn> get $columns => [
        id,
        cityId,
        calculationMethod,
        madhab,
        masterPinHash,
        masterPinSalt,
        lastProcessedDate,
        streakGraceMinutes
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'household_settings';
  @override
  VerificationContext validateIntegrity(Insertable<HouseholdSetting> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('city_id')) {
      context.handle(_cityIdMeta,
          cityId.isAcceptableOrUnknown(data['city_id']!, _cityIdMeta));
    } else if (isInserting) {
      context.missing(_cityIdMeta);
    }
    if (data.containsKey('calculation_method')) {
      context.handle(
          _calculationMethodMeta,
          calculationMethod.isAcceptableOrUnknown(
              data['calculation_method']!, _calculationMethodMeta));
    } else if (isInserting) {
      context.missing(_calculationMethodMeta);
    }
    if (data.containsKey('madhab')) {
      context.handle(_madhabMeta,
          madhab.isAcceptableOrUnknown(data['madhab']!, _madhabMeta));
    }
    if (data.containsKey('master_pin_hash')) {
      context.handle(
          _masterPinHashMeta,
          masterPinHash.isAcceptableOrUnknown(
              data['master_pin_hash']!, _masterPinHashMeta));
    } else if (isInserting) {
      context.missing(_masterPinHashMeta);
    }
    if (data.containsKey('master_pin_salt')) {
      context.handle(
          _masterPinSaltMeta,
          masterPinSalt.isAcceptableOrUnknown(
              data['master_pin_salt']!, _masterPinSaltMeta));
    } else if (isInserting) {
      context.missing(_masterPinSaltMeta);
    }
    if (data.containsKey('last_processed_date')) {
      context.handle(
          _lastProcessedDateMeta,
          lastProcessedDate.isAcceptableOrUnknown(
              data['last_processed_date']!, _lastProcessedDateMeta));
    }
    if (data.containsKey('streak_grace_minutes')) {
      context.handle(
          _streakGraceMinutesMeta,
          streakGraceMinutes.isAcceptableOrUnknown(
              data['streak_grace_minutes']!, _streakGraceMinutesMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  HouseholdSetting map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return HouseholdSetting(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      cityId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}city_id'])!,
      calculationMethod: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}calculation_method'])!,
      madhab: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}madhab'])!,
      masterPinHash: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}master_pin_hash'])!,
      masterPinSalt: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}master_pin_salt'])!,
      lastProcessedDate: attachedDatabase.typeMapping.read(
          DriftSqlType.dateTime, data['${effectivePrefix}last_processed_date']),
      streakGraceMinutes: attachedDatabase.typeMapping.read(
          DriftSqlType.int, data['${effectivePrefix}streak_grace_minutes'])!,
    );
  }

  @override
  $HouseholdSettingsTable createAlias(String alias) {
    return $HouseholdSettingsTable(attachedDatabase, alias);
  }
}

class HouseholdSetting extends DataClass
    implements Insertable<HouseholdSetting> {
  final int id;
  final String cityId;
  final String calculationMethod;
  final String madhab;
  final String masterPinHash;
  final String masterPinSalt;

  /// Watermark for the automatic qaza backfill (see QazaBackfillService).
  /// Null means household setup hasn't run yet or the first day hasn't been
  /// processed.
  final DateTime? lastProcessedDate;
  final int streakGraceMinutes;
  const HouseholdSetting(
      {required this.id,
      required this.cityId,
      required this.calculationMethod,
      required this.madhab,
      required this.masterPinHash,
      required this.masterPinSalt,
      this.lastProcessedDate,
      required this.streakGraceMinutes});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['city_id'] = Variable<String>(cityId);
    map['calculation_method'] = Variable<String>(calculationMethod);
    map['madhab'] = Variable<String>(madhab);
    map['master_pin_hash'] = Variable<String>(masterPinHash);
    map['master_pin_salt'] = Variable<String>(masterPinSalt);
    if (!nullToAbsent || lastProcessedDate != null) {
      map['last_processed_date'] = Variable<DateTime>(lastProcessedDate);
    }
    map['streak_grace_minutes'] = Variable<int>(streakGraceMinutes);
    return map;
  }

  HouseholdSettingsCompanion toCompanion(bool nullToAbsent) {
    return HouseholdSettingsCompanion(
      id: Value(id),
      cityId: Value(cityId),
      calculationMethod: Value(calculationMethod),
      madhab: Value(madhab),
      masterPinHash: Value(masterPinHash),
      masterPinSalt: Value(masterPinSalt),
      lastProcessedDate: lastProcessedDate == null && nullToAbsent
          ? const Value.absent()
          : Value(lastProcessedDate),
      streakGraceMinutes: Value(streakGraceMinutes),
    );
  }

  factory HouseholdSetting.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return HouseholdSetting(
      id: serializer.fromJson<int>(json['id']),
      cityId: serializer.fromJson<String>(json['cityId']),
      calculationMethod: serializer.fromJson<String>(json['calculationMethod']),
      madhab: serializer.fromJson<String>(json['madhab']),
      masterPinHash: serializer.fromJson<String>(json['masterPinHash']),
      masterPinSalt: serializer.fromJson<String>(json['masterPinSalt']),
      lastProcessedDate:
          serializer.fromJson<DateTime?>(json['lastProcessedDate']),
      streakGraceMinutes: serializer.fromJson<int>(json['streakGraceMinutes']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'cityId': serializer.toJson<String>(cityId),
      'calculationMethod': serializer.toJson<String>(calculationMethod),
      'madhab': serializer.toJson<String>(madhab),
      'masterPinHash': serializer.toJson<String>(masterPinHash),
      'masterPinSalt': serializer.toJson<String>(masterPinSalt),
      'lastProcessedDate': serializer.toJson<DateTime?>(lastProcessedDate),
      'streakGraceMinutes': serializer.toJson<int>(streakGraceMinutes),
    };
  }

  HouseholdSetting copyWith(
          {int? id,
          String? cityId,
          String? calculationMethod,
          String? madhab,
          String? masterPinHash,
          String? masterPinSalt,
          Value<DateTime?> lastProcessedDate = const Value.absent(),
          int? streakGraceMinutes}) =>
      HouseholdSetting(
        id: id ?? this.id,
        cityId: cityId ?? this.cityId,
        calculationMethod: calculationMethod ?? this.calculationMethod,
        madhab: madhab ?? this.madhab,
        masterPinHash: masterPinHash ?? this.masterPinHash,
        masterPinSalt: masterPinSalt ?? this.masterPinSalt,
        lastProcessedDate: lastProcessedDate.present
            ? lastProcessedDate.value
            : this.lastProcessedDate,
        streakGraceMinutes: streakGraceMinutes ?? this.streakGraceMinutes,
      );
  HouseholdSetting copyWithCompanion(HouseholdSettingsCompanion data) {
    return HouseholdSetting(
      id: data.id.present ? data.id.value : this.id,
      cityId: data.cityId.present ? data.cityId.value : this.cityId,
      calculationMethod: data.calculationMethod.present
          ? data.calculationMethod.value
          : this.calculationMethod,
      madhab: data.madhab.present ? data.madhab.value : this.madhab,
      masterPinHash: data.masterPinHash.present
          ? data.masterPinHash.value
          : this.masterPinHash,
      masterPinSalt: data.masterPinSalt.present
          ? data.masterPinSalt.value
          : this.masterPinSalt,
      lastProcessedDate: data.lastProcessedDate.present
          ? data.lastProcessedDate.value
          : this.lastProcessedDate,
      streakGraceMinutes: data.streakGraceMinutes.present
          ? data.streakGraceMinutes.value
          : this.streakGraceMinutes,
    );
  }

  @override
  String toString() {
    return (StringBuffer('HouseholdSetting(')
          ..write('id: $id, ')
          ..write('cityId: $cityId, ')
          ..write('calculationMethod: $calculationMethod, ')
          ..write('madhab: $madhab, ')
          ..write('masterPinHash: $masterPinHash, ')
          ..write('masterPinSalt: $masterPinSalt, ')
          ..write('lastProcessedDate: $lastProcessedDate, ')
          ..write('streakGraceMinutes: $streakGraceMinutes')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, cityId, calculationMethod, madhab,
      masterPinHash, masterPinSalt, lastProcessedDate, streakGraceMinutes);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is HouseholdSetting &&
          other.id == this.id &&
          other.cityId == this.cityId &&
          other.calculationMethod == this.calculationMethod &&
          other.madhab == this.madhab &&
          other.masterPinHash == this.masterPinHash &&
          other.masterPinSalt == this.masterPinSalt &&
          other.lastProcessedDate == this.lastProcessedDate &&
          other.streakGraceMinutes == this.streakGraceMinutes);
}

class HouseholdSettingsCompanion extends UpdateCompanion<HouseholdSetting> {
  final Value<int> id;
  final Value<String> cityId;
  final Value<String> calculationMethod;
  final Value<String> madhab;
  final Value<String> masterPinHash;
  final Value<String> masterPinSalt;
  final Value<DateTime?> lastProcessedDate;
  final Value<int> streakGraceMinutes;
  const HouseholdSettingsCompanion({
    this.id = const Value.absent(),
    this.cityId = const Value.absent(),
    this.calculationMethod = const Value.absent(),
    this.madhab = const Value.absent(),
    this.masterPinHash = const Value.absent(),
    this.masterPinSalt = const Value.absent(),
    this.lastProcessedDate = const Value.absent(),
    this.streakGraceMinutes = const Value.absent(),
  });
  HouseholdSettingsCompanion.insert({
    this.id = const Value.absent(),
    required String cityId,
    required String calculationMethod,
    this.madhab = const Value.absent(),
    required String masterPinHash,
    required String masterPinSalt,
    this.lastProcessedDate = const Value.absent(),
    this.streakGraceMinutes = const Value.absent(),
  })  : cityId = Value(cityId),
        calculationMethod = Value(calculationMethod),
        masterPinHash = Value(masterPinHash),
        masterPinSalt = Value(masterPinSalt);
  static Insertable<HouseholdSetting> custom({
    Expression<int>? id,
    Expression<String>? cityId,
    Expression<String>? calculationMethod,
    Expression<String>? madhab,
    Expression<String>? masterPinHash,
    Expression<String>? masterPinSalt,
    Expression<DateTime>? lastProcessedDate,
    Expression<int>? streakGraceMinutes,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (cityId != null) 'city_id': cityId,
      if (calculationMethod != null) 'calculation_method': calculationMethod,
      if (madhab != null) 'madhab': madhab,
      if (masterPinHash != null) 'master_pin_hash': masterPinHash,
      if (masterPinSalt != null) 'master_pin_salt': masterPinSalt,
      if (lastProcessedDate != null) 'last_processed_date': lastProcessedDate,
      if (streakGraceMinutes != null)
        'streak_grace_minutes': streakGraceMinutes,
    });
  }

  HouseholdSettingsCompanion copyWith(
      {Value<int>? id,
      Value<String>? cityId,
      Value<String>? calculationMethod,
      Value<String>? madhab,
      Value<String>? masterPinHash,
      Value<String>? masterPinSalt,
      Value<DateTime?>? lastProcessedDate,
      Value<int>? streakGraceMinutes}) {
    return HouseholdSettingsCompanion(
      id: id ?? this.id,
      cityId: cityId ?? this.cityId,
      calculationMethod: calculationMethod ?? this.calculationMethod,
      madhab: madhab ?? this.madhab,
      masterPinHash: masterPinHash ?? this.masterPinHash,
      masterPinSalt: masterPinSalt ?? this.masterPinSalt,
      lastProcessedDate: lastProcessedDate ?? this.lastProcessedDate,
      streakGraceMinutes: streakGraceMinutes ?? this.streakGraceMinutes,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (cityId.present) {
      map['city_id'] = Variable<String>(cityId.value);
    }
    if (calculationMethod.present) {
      map['calculation_method'] = Variable<String>(calculationMethod.value);
    }
    if (madhab.present) {
      map['madhab'] = Variable<String>(madhab.value);
    }
    if (masterPinHash.present) {
      map['master_pin_hash'] = Variable<String>(masterPinHash.value);
    }
    if (masterPinSalt.present) {
      map['master_pin_salt'] = Variable<String>(masterPinSalt.value);
    }
    if (lastProcessedDate.present) {
      map['last_processed_date'] = Variable<DateTime>(lastProcessedDate.value);
    }
    if (streakGraceMinutes.present) {
      map['streak_grace_minutes'] = Variable<int>(streakGraceMinutes.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('HouseholdSettingsCompanion(')
          ..write('id: $id, ')
          ..write('cityId: $cityId, ')
          ..write('calculationMethod: $calculationMethod, ')
          ..write('madhab: $madhab, ')
          ..write('masterPinHash: $masterPinHash, ')
          ..write('masterPinSalt: $masterPinSalt, ')
          ..write('lastProcessedDate: $lastProcessedDate, ')
          ..write('streakGraceMinutes: $streakGraceMinutes')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $MembersTable members = $MembersTable(this);
  late final $MemberBadgesTable memberBadges = $MemberBadgesTable(this);
  late final $DailyPrayerRecordsTable dailyPrayerRecords =
      $DailyPrayerRecordsTable(this);
  late final $QazaCompletionEventsTable qazaCompletionEvents =
      $QazaCompletionEventsTable(this);
  late final $RewardsTable rewards = $RewardsTable(this);
  late final $HouseholdSettingsTable householdSettings =
      $HouseholdSettingsTable(this);
  late final MembersDao membersDao = MembersDao(this as AppDatabase);
  late final PrayerRecordsDao prayerRecordsDao =
      PrayerRecordsDao(this as AppDatabase);
  late final QazaDao qazaDao = QazaDao(this as AppDatabase);
  late final RewardsDao rewardsDao = RewardsDao(this as AppDatabase);
  late final SettingsDao settingsDao = SettingsDao(this as AppDatabase);
  late final MemberBadgesDao memberBadgesDao =
      MemberBadgesDao(this as AppDatabase);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
        members,
        memberBadges,
        dailyPrayerRecords,
        qazaCompletionEvents,
        rewards,
        householdSettings
      ];
}

typedef $$MembersTableCreateCompanionBuilder = MembersCompanion Function({
  required String id,
  required String name,
  required int avatarColor,
  required String avatarIcon,
  required String pinHash,
  required String pinSalt,
  required MemberRole role,
  Value<int> totalPoints,
  Value<DateTime> createdAt,
  Value<bool> isArchived,
  Value<int> rowid,
});
typedef $$MembersTableUpdateCompanionBuilder = MembersCompanion Function({
  Value<String> id,
  Value<String> name,
  Value<int> avatarColor,
  Value<String> avatarIcon,
  Value<String> pinHash,
  Value<String> pinSalt,
  Value<MemberRole> role,
  Value<int> totalPoints,
  Value<DateTime> createdAt,
  Value<bool> isArchived,
  Value<int> rowid,
});

final class $$MembersTableReferences
    extends BaseReferences<_$AppDatabase, $MembersTable, Member> {
  $$MembersTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$MemberBadgesTable, List<MemberBadge>>
      _memberBadgesRefsTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.memberBadges,
              aliasName: 'members__id__member_badges__member_id');

  $$MemberBadgesTableProcessedTableManager get memberBadgesRefs {
    final manager = $$MemberBadgesTableTableManager($_db, $_db.memberBadges)
        .filter((f) => f.memberId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_memberBadgesRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$DailyPrayerRecordsTable, List<DailyPrayerRecord>>
      _dailyPrayerRecordsRefsTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.dailyPrayerRecords,
              aliasName: 'members__id__daily_prayer_records__member_id');

  $$DailyPrayerRecordsTableProcessedTableManager get dailyPrayerRecordsRefs {
    final manager = $$DailyPrayerRecordsTableTableManager(
            $_db, $_db.dailyPrayerRecords)
        .filter((f) => f.memberId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache =
        $_typedResult.readTableOrNull(_dailyPrayerRecordsRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$QazaCompletionEventsTable,
      List<QazaCompletionEvent>> _qazaCompletionEventsRefsTable(
          _$AppDatabase db) =>
      MultiTypedResultKey.fromTable(db.qazaCompletionEvents,
          aliasName: 'members__id__qaza_completion_events__member_id');

  $$QazaCompletionEventsTableProcessedTableManager
      get qazaCompletionEventsRefs {
    final manager = $$QazaCompletionEventsTableTableManager(
            $_db, $_db.qazaCompletionEvents)
        .filter((f) => f.memberId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache =
        $_typedResult.readTableOrNull(_qazaCompletionEventsRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$RewardsTable, List<Reward>> _rewardsRefsTable(
          _$AppDatabase db) =>
      MultiTypedResultKey.fromTable(db.rewards,
          aliasName: 'members__id__rewards__created_by_member_id');

  $$RewardsTableProcessedTableManager get rewardsRefs {
    final manager = $$RewardsTableTableManager($_db, $_db.rewards).filter(
        (f) => f.createdByMemberId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_rewardsRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$MembersTableFilterComposer
    extends Composer<_$AppDatabase, $MembersTable> {
  $$MembersTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get avatarColor => $composableBuilder(
      column: $table.avatarColor, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get avatarIcon => $composableBuilder(
      column: $table.avatarIcon, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get pinHash => $composableBuilder(
      column: $table.pinHash, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get pinSalt => $composableBuilder(
      column: $table.pinSalt, builder: (column) => ColumnFilters(column));

  ColumnWithTypeConverterFilters<MemberRole, MemberRole, String> get role =>
      $composableBuilder(
          column: $table.role,
          builder: (column) => ColumnWithTypeConverterFilters(column));

  ColumnFilters<int> get totalPoints => $composableBuilder(
      column: $table.totalPoints, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get isArchived => $composableBuilder(
      column: $table.isArchived, builder: (column) => ColumnFilters(column));

  Expression<bool> memberBadgesRefs(
      Expression<bool> Function($$MemberBadgesTableFilterComposer f) f) {
    final $$MemberBadgesTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.memberBadges,
        getReferencedColumn: (t) => t.memberId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$MemberBadgesTableFilterComposer(
              $db: $db,
              $table: $db.memberBadges,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<bool> dailyPrayerRecordsRefs(
      Expression<bool> Function($$DailyPrayerRecordsTableFilterComposer f) f) {
    final $$DailyPrayerRecordsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.dailyPrayerRecords,
        getReferencedColumn: (t) => t.memberId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$DailyPrayerRecordsTableFilterComposer(
              $db: $db,
              $table: $db.dailyPrayerRecords,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<bool> qazaCompletionEventsRefs(
      Expression<bool> Function($$QazaCompletionEventsTableFilterComposer f)
          f) {
    final $$QazaCompletionEventsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.qazaCompletionEvents,
        getReferencedColumn: (t) => t.memberId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$QazaCompletionEventsTableFilterComposer(
              $db: $db,
              $table: $db.qazaCompletionEvents,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<bool> rewardsRefs(
      Expression<bool> Function($$RewardsTableFilterComposer f) f) {
    final $$RewardsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.rewards,
        getReferencedColumn: (t) => t.createdByMemberId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$RewardsTableFilterComposer(
              $db: $db,
              $table: $db.rewards,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$MembersTableOrderingComposer
    extends Composer<_$AppDatabase, $MembersTable> {
  $$MembersTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get avatarColor => $composableBuilder(
      column: $table.avatarColor, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get avatarIcon => $composableBuilder(
      column: $table.avatarIcon, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get pinHash => $composableBuilder(
      column: $table.pinHash, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get pinSalt => $composableBuilder(
      column: $table.pinSalt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get role => $composableBuilder(
      column: $table.role, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get totalPoints => $composableBuilder(
      column: $table.totalPoints, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get isArchived => $composableBuilder(
      column: $table.isArchived, builder: (column) => ColumnOrderings(column));
}

class $$MembersTableAnnotationComposer
    extends Composer<_$AppDatabase, $MembersTable> {
  $$MembersTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<int> get avatarColor => $composableBuilder(
      column: $table.avatarColor, builder: (column) => column);

  GeneratedColumn<String> get avatarIcon => $composableBuilder(
      column: $table.avatarIcon, builder: (column) => column);

  GeneratedColumn<String> get pinHash =>
      $composableBuilder(column: $table.pinHash, builder: (column) => column);

  GeneratedColumn<String> get pinSalt =>
      $composableBuilder(column: $table.pinSalt, builder: (column) => column);

  GeneratedColumnWithTypeConverter<MemberRole, String> get role =>
      $composableBuilder(column: $table.role, builder: (column) => column);

  GeneratedColumn<int> get totalPoints => $composableBuilder(
      column: $table.totalPoints, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<bool> get isArchived => $composableBuilder(
      column: $table.isArchived, builder: (column) => column);

  Expression<T> memberBadgesRefs<T extends Object>(
      Expression<T> Function($$MemberBadgesTableAnnotationComposer a) f) {
    final $$MemberBadgesTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.memberBadges,
        getReferencedColumn: (t) => t.memberId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$MemberBadgesTableAnnotationComposer(
              $db: $db,
              $table: $db.memberBadges,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<T> dailyPrayerRecordsRefs<T extends Object>(
      Expression<T> Function($$DailyPrayerRecordsTableAnnotationComposer a) f) {
    final $$DailyPrayerRecordsTableAnnotationComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.id,
            referencedTable: $db.dailyPrayerRecords,
            getReferencedColumn: (t) => t.memberId,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$DailyPrayerRecordsTableAnnotationComposer(
                  $db: $db,
                  $table: $db.dailyPrayerRecords,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return f(composer);
  }

  Expression<T> qazaCompletionEventsRefs<T extends Object>(
      Expression<T> Function($$QazaCompletionEventsTableAnnotationComposer a)
          f) {
    final $$QazaCompletionEventsTableAnnotationComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.id,
            referencedTable: $db.qazaCompletionEvents,
            getReferencedColumn: (t) => t.memberId,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$QazaCompletionEventsTableAnnotationComposer(
                  $db: $db,
                  $table: $db.qazaCompletionEvents,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return f(composer);
  }

  Expression<T> rewardsRefs<T extends Object>(
      Expression<T> Function($$RewardsTableAnnotationComposer a) f) {
    final $$RewardsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.rewards,
        getReferencedColumn: (t) => t.createdByMemberId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$RewardsTableAnnotationComposer(
              $db: $db,
              $table: $db.rewards,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$MembersTableTableManager extends RootTableManager<
    _$AppDatabase,
    $MembersTable,
    Member,
    $$MembersTableFilterComposer,
    $$MembersTableOrderingComposer,
    $$MembersTableAnnotationComposer,
    $$MembersTableCreateCompanionBuilder,
    $$MembersTableUpdateCompanionBuilder,
    (Member, $$MembersTableReferences),
    Member,
    PrefetchHooks Function(
        {bool memberBadgesRefs,
        bool dailyPrayerRecordsRefs,
        bool qazaCompletionEventsRefs,
        bool rewardsRefs})> {
  $$MembersTableTableManager(_$AppDatabase db, $MembersTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MembersTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MembersTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MembersTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> name = const Value.absent(),
            Value<int> avatarColor = const Value.absent(),
            Value<String> avatarIcon = const Value.absent(),
            Value<String> pinHash = const Value.absent(),
            Value<String> pinSalt = const Value.absent(),
            Value<MemberRole> role = const Value.absent(),
            Value<int> totalPoints = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<bool> isArchived = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              MembersCompanion(
            id: id,
            name: name,
            avatarColor: avatarColor,
            avatarIcon: avatarIcon,
            pinHash: pinHash,
            pinSalt: pinSalt,
            role: role,
            totalPoints: totalPoints,
            createdAt: createdAt,
            isArchived: isArchived,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String name,
            required int avatarColor,
            required String avatarIcon,
            required String pinHash,
            required String pinSalt,
            required MemberRole role,
            Value<int> totalPoints = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<bool> isArchived = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              MembersCompanion.insert(
            id: id,
            name: name,
            avatarColor: avatarColor,
            avatarIcon: avatarIcon,
            pinHash: pinHash,
            pinSalt: pinSalt,
            role: role,
            totalPoints: totalPoints,
            createdAt: createdAt,
            isArchived: isArchived,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) =>
                  (e.readTable(table), $$MembersTableReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: (
              {memberBadgesRefs = false,
              dailyPrayerRecordsRefs = false,
              qazaCompletionEventsRefs = false,
              rewardsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (memberBadgesRefs) db.memberBadges,
                if (dailyPrayerRecordsRefs) db.dailyPrayerRecords,
                if (qazaCompletionEventsRefs) db.qazaCompletionEvents,
                if (rewardsRefs) db.rewards
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (memberBadgesRefs)
                    await $_getPrefetchedData<Member, $MembersTable,
                            MemberBadge>(
                        currentTable: table,
                        referencedTable:
                            $$MembersTableReferences._memberBadgesRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$MembersTableReferences(db, table, p0)
                                .memberBadgesRefs,
                        referencedItemsForCurrentItem: (item,
                                referencedItems) =>
                            referencedItems.where((e) => e.memberId == item.id),
                        typedResults: items),
                  if (dailyPrayerRecordsRefs)
                    await $_getPrefetchedData<Member, $MembersTable,
                            DailyPrayerRecord>(
                        currentTable: table,
                        referencedTable: $$MembersTableReferences
                            ._dailyPrayerRecordsRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$MembersTableReferences(db, table, p0)
                                .dailyPrayerRecordsRefs,
                        referencedItemsForCurrentItem: (item,
                                referencedItems) =>
                            referencedItems.where((e) => e.memberId == item.id),
                        typedResults: items),
                  if (qazaCompletionEventsRefs)
                    await $_getPrefetchedData<Member, $MembersTable,
                            QazaCompletionEvent>(
                        currentTable: table,
                        referencedTable: $$MembersTableReferences
                            ._qazaCompletionEventsRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$MembersTableReferences(db, table, p0)
                                .qazaCompletionEventsRefs,
                        referencedItemsForCurrentItem: (item,
                                referencedItems) =>
                            referencedItems.where((e) => e.memberId == item.id),
                        typedResults: items),
                  if (rewardsRefs)
                    await $_getPrefetchedData<Member, $MembersTable, Reward>(
                        currentTable: table,
                        referencedTable:
                            $$MembersTableReferences._rewardsRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$MembersTableReferences(db, table, p0).rewardsRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.createdByMemberId == item.id),
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$MembersTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $MembersTable,
    Member,
    $$MembersTableFilterComposer,
    $$MembersTableOrderingComposer,
    $$MembersTableAnnotationComposer,
    $$MembersTableCreateCompanionBuilder,
    $$MembersTableUpdateCompanionBuilder,
    (Member, $$MembersTableReferences),
    Member,
    PrefetchHooks Function(
        {bool memberBadgesRefs,
        bool dailyPrayerRecordsRefs,
        bool qazaCompletionEventsRefs,
        bool rewardsRefs})>;
typedef $$MemberBadgesTableCreateCompanionBuilder = MemberBadgesCompanion
    Function({
  Value<int> id,
  required String memberId,
  required String badgeKey,
  Value<DateTime> earnedAt,
});
typedef $$MemberBadgesTableUpdateCompanionBuilder = MemberBadgesCompanion
    Function({
  Value<int> id,
  Value<String> memberId,
  Value<String> badgeKey,
  Value<DateTime> earnedAt,
});

final class $$MemberBadgesTableReferences
    extends BaseReferences<_$AppDatabase, $MemberBadgesTable, MemberBadge> {
  $$MemberBadgesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $MembersTable _memberIdTable(_$AppDatabase db) =>
      db.members.createAlias('member_badges__member_id__members__id');

  $$MembersTableProcessedTableManager get memberId {
    final $_column = $_itemColumn<String>('member_id')!;

    final manager = $$MembersTableTableManager($_db, $_db.members)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_memberIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$MemberBadgesTableFilterComposer
    extends Composer<_$AppDatabase, $MemberBadgesTable> {
  $$MemberBadgesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get badgeKey => $composableBuilder(
      column: $table.badgeKey, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get earnedAt => $composableBuilder(
      column: $table.earnedAt, builder: (column) => ColumnFilters(column));

  $$MembersTableFilterComposer get memberId {
    final $$MembersTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.memberId,
        referencedTable: $db.members,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$MembersTableFilterComposer(
              $db: $db,
              $table: $db.members,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$MemberBadgesTableOrderingComposer
    extends Composer<_$AppDatabase, $MemberBadgesTable> {
  $$MemberBadgesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get badgeKey => $composableBuilder(
      column: $table.badgeKey, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get earnedAt => $composableBuilder(
      column: $table.earnedAt, builder: (column) => ColumnOrderings(column));

  $$MembersTableOrderingComposer get memberId {
    final $$MembersTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.memberId,
        referencedTable: $db.members,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$MembersTableOrderingComposer(
              $db: $db,
              $table: $db.members,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$MemberBadgesTableAnnotationComposer
    extends Composer<_$AppDatabase, $MemberBadgesTable> {
  $$MemberBadgesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get badgeKey =>
      $composableBuilder(column: $table.badgeKey, builder: (column) => column);

  GeneratedColumn<DateTime> get earnedAt =>
      $composableBuilder(column: $table.earnedAt, builder: (column) => column);

  $$MembersTableAnnotationComposer get memberId {
    final $$MembersTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.memberId,
        referencedTable: $db.members,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$MembersTableAnnotationComposer(
              $db: $db,
              $table: $db.members,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$MemberBadgesTableTableManager extends RootTableManager<
    _$AppDatabase,
    $MemberBadgesTable,
    MemberBadge,
    $$MemberBadgesTableFilterComposer,
    $$MemberBadgesTableOrderingComposer,
    $$MemberBadgesTableAnnotationComposer,
    $$MemberBadgesTableCreateCompanionBuilder,
    $$MemberBadgesTableUpdateCompanionBuilder,
    (MemberBadge, $$MemberBadgesTableReferences),
    MemberBadge,
    PrefetchHooks Function({bool memberId})> {
  $$MemberBadgesTableTableManager(_$AppDatabase db, $MemberBadgesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MemberBadgesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MemberBadgesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MemberBadgesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> memberId = const Value.absent(),
            Value<String> badgeKey = const Value.absent(),
            Value<DateTime> earnedAt = const Value.absent(),
          }) =>
              MemberBadgesCompanion(
            id: id,
            memberId: memberId,
            badgeKey: badgeKey,
            earnedAt: earnedAt,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String memberId,
            required String badgeKey,
            Value<DateTime> earnedAt = const Value.absent(),
          }) =>
              MemberBadgesCompanion.insert(
            id: id,
            memberId: memberId,
            badgeKey: badgeKey,
            earnedAt: earnedAt,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$MemberBadgesTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: ({memberId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
                  T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic>>(state) {
                if (memberId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.memberId,
                    referencedTable:
                        $$MemberBadgesTableReferences._memberIdTable(db),
                    referencedColumn:
                        $$MemberBadgesTableReferences._memberIdTable(db).id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ));
}

typedef $$MemberBadgesTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $MemberBadgesTable,
    MemberBadge,
    $$MemberBadgesTableFilterComposer,
    $$MemberBadgesTableOrderingComposer,
    $$MemberBadgesTableAnnotationComposer,
    $$MemberBadgesTableCreateCompanionBuilder,
    $$MemberBadgesTableUpdateCompanionBuilder,
    (MemberBadge, $$MemberBadgesTableReferences),
    MemberBadge,
    PrefetchHooks Function({bool memberId})>;
typedef $$DailyPrayerRecordsTableCreateCompanionBuilder
    = DailyPrayerRecordsCompanion Function({
  Value<int> id,
  required String memberId,
  required DateTime prayerDate,
  required PrayerType prayerType,
  required PrayerStatus status,
  Value<DateTime> recordedAt,
  Value<bool> autoRecorded,
});
typedef $$DailyPrayerRecordsTableUpdateCompanionBuilder
    = DailyPrayerRecordsCompanion Function({
  Value<int> id,
  Value<String> memberId,
  Value<DateTime> prayerDate,
  Value<PrayerType> prayerType,
  Value<PrayerStatus> status,
  Value<DateTime> recordedAt,
  Value<bool> autoRecorded,
});

final class $$DailyPrayerRecordsTableReferences extends BaseReferences<
    _$AppDatabase, $DailyPrayerRecordsTable, DailyPrayerRecord> {
  $$DailyPrayerRecordsTableReferences(
      super.$_db, super.$_table, super.$_typedResult);

  static $MembersTable _memberIdTable(_$AppDatabase db) =>
      db.members.createAlias('daily_prayer_records__member_id__members__id');

  $$MembersTableProcessedTableManager get memberId {
    final $_column = $_itemColumn<String>('member_id')!;

    final manager = $$MembersTableTableManager($_db, $_db.members)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_memberIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static MultiTypedResultKey<$QazaCompletionEventsTable,
      List<QazaCompletionEvent>> _qazaCompletionEventsRefsTable(
          _$AppDatabase db) =>
      MultiTypedResultKey.fromTable(db.qazaCompletionEvents,
          aliasName:
              'daily_prayer_records__id__qaza_completion_events__source_daily_record_id');

  $$QazaCompletionEventsTableProcessedTableManager
      get qazaCompletionEventsRefs {
    final manager =
        $$QazaCompletionEventsTableTableManager($_db, $_db.qazaCompletionEvents)
            .filter((f) =>
                f.sourceDailyRecordId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache =
        $_typedResult.readTableOrNull(_qazaCompletionEventsRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$DailyPrayerRecordsTableFilterComposer
    extends Composer<_$AppDatabase, $DailyPrayerRecordsTable> {
  $$DailyPrayerRecordsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get prayerDate => $composableBuilder(
      column: $table.prayerDate, builder: (column) => ColumnFilters(column));

  ColumnWithTypeConverterFilters<PrayerType, PrayerType, String>
      get prayerType => $composableBuilder(
          column: $table.prayerType,
          builder: (column) => ColumnWithTypeConverterFilters(column));

  ColumnWithTypeConverterFilters<PrayerStatus, PrayerStatus, String>
      get status => $composableBuilder(
          column: $table.status,
          builder: (column) => ColumnWithTypeConverterFilters(column));

  ColumnFilters<DateTime> get recordedAt => $composableBuilder(
      column: $table.recordedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get autoRecorded => $composableBuilder(
      column: $table.autoRecorded, builder: (column) => ColumnFilters(column));

  $$MembersTableFilterComposer get memberId {
    final $$MembersTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.memberId,
        referencedTable: $db.members,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$MembersTableFilterComposer(
              $db: $db,
              $table: $db.members,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  Expression<bool> qazaCompletionEventsRefs(
      Expression<bool> Function($$QazaCompletionEventsTableFilterComposer f)
          f) {
    final $$QazaCompletionEventsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.qazaCompletionEvents,
        getReferencedColumn: (t) => t.sourceDailyRecordId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$QazaCompletionEventsTableFilterComposer(
              $db: $db,
              $table: $db.qazaCompletionEvents,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$DailyPrayerRecordsTableOrderingComposer
    extends Composer<_$AppDatabase, $DailyPrayerRecordsTable> {
  $$DailyPrayerRecordsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get prayerDate => $composableBuilder(
      column: $table.prayerDate, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get prayerType => $composableBuilder(
      column: $table.prayerType, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get status => $composableBuilder(
      column: $table.status, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get recordedAt => $composableBuilder(
      column: $table.recordedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get autoRecorded => $composableBuilder(
      column: $table.autoRecorded,
      builder: (column) => ColumnOrderings(column));

  $$MembersTableOrderingComposer get memberId {
    final $$MembersTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.memberId,
        referencedTable: $db.members,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$MembersTableOrderingComposer(
              $db: $db,
              $table: $db.members,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$DailyPrayerRecordsTableAnnotationComposer
    extends Composer<_$AppDatabase, $DailyPrayerRecordsTable> {
  $$DailyPrayerRecordsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get prayerDate => $composableBuilder(
      column: $table.prayerDate, builder: (column) => column);

  GeneratedColumnWithTypeConverter<PrayerType, String> get prayerType =>
      $composableBuilder(
          column: $table.prayerType, builder: (column) => column);

  GeneratedColumnWithTypeConverter<PrayerStatus, String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<DateTime> get recordedAt => $composableBuilder(
      column: $table.recordedAt, builder: (column) => column);

  GeneratedColumn<bool> get autoRecorded => $composableBuilder(
      column: $table.autoRecorded, builder: (column) => column);

  $$MembersTableAnnotationComposer get memberId {
    final $$MembersTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.memberId,
        referencedTable: $db.members,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$MembersTableAnnotationComposer(
              $db: $db,
              $table: $db.members,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  Expression<T> qazaCompletionEventsRefs<T extends Object>(
      Expression<T> Function($$QazaCompletionEventsTableAnnotationComposer a)
          f) {
    final $$QazaCompletionEventsTableAnnotationComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.id,
            referencedTable: $db.qazaCompletionEvents,
            getReferencedColumn: (t) => t.sourceDailyRecordId,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$QazaCompletionEventsTableAnnotationComposer(
                  $db: $db,
                  $table: $db.qazaCompletionEvents,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return f(composer);
  }
}

class $$DailyPrayerRecordsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $DailyPrayerRecordsTable,
    DailyPrayerRecord,
    $$DailyPrayerRecordsTableFilterComposer,
    $$DailyPrayerRecordsTableOrderingComposer,
    $$DailyPrayerRecordsTableAnnotationComposer,
    $$DailyPrayerRecordsTableCreateCompanionBuilder,
    $$DailyPrayerRecordsTableUpdateCompanionBuilder,
    (DailyPrayerRecord, $$DailyPrayerRecordsTableReferences),
    DailyPrayerRecord,
    PrefetchHooks Function({bool memberId, bool qazaCompletionEventsRefs})> {
  $$DailyPrayerRecordsTableTableManager(
      _$AppDatabase db, $DailyPrayerRecordsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DailyPrayerRecordsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DailyPrayerRecordsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DailyPrayerRecordsTableAnnotationComposer(
                  $db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> memberId = const Value.absent(),
            Value<DateTime> prayerDate = const Value.absent(),
            Value<PrayerType> prayerType = const Value.absent(),
            Value<PrayerStatus> status = const Value.absent(),
            Value<DateTime> recordedAt = const Value.absent(),
            Value<bool> autoRecorded = const Value.absent(),
          }) =>
              DailyPrayerRecordsCompanion(
            id: id,
            memberId: memberId,
            prayerDate: prayerDate,
            prayerType: prayerType,
            status: status,
            recordedAt: recordedAt,
            autoRecorded: autoRecorded,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String memberId,
            required DateTime prayerDate,
            required PrayerType prayerType,
            required PrayerStatus status,
            Value<DateTime> recordedAt = const Value.absent(),
            Value<bool> autoRecorded = const Value.absent(),
          }) =>
              DailyPrayerRecordsCompanion.insert(
            id: id,
            memberId: memberId,
            prayerDate: prayerDate,
            prayerType: prayerType,
            status: status,
            recordedAt: recordedAt,
            autoRecorded: autoRecorded,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$DailyPrayerRecordsTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: (
              {memberId = false, qazaCompletionEventsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (qazaCompletionEventsRefs) db.qazaCompletionEvents
              ],
              addJoins: <
                  T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic>>(state) {
                if (memberId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.memberId,
                    referencedTable:
                        $$DailyPrayerRecordsTableReferences._memberIdTable(db),
                    referencedColumn: $$DailyPrayerRecordsTableReferences
                        ._memberIdTable(db)
                        .id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [
                  if (qazaCompletionEventsRefs)
                    await $_getPrefetchedData<DailyPrayerRecord,
                            $DailyPrayerRecordsTable, QazaCompletionEvent>(
                        currentTable: table,
                        referencedTable: $$DailyPrayerRecordsTableReferences
                            ._qazaCompletionEventsRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$DailyPrayerRecordsTableReferences(db, table, p0)
                                .qazaCompletionEventsRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.sourceDailyRecordId == item.id),
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$DailyPrayerRecordsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $DailyPrayerRecordsTable,
    DailyPrayerRecord,
    $$DailyPrayerRecordsTableFilterComposer,
    $$DailyPrayerRecordsTableOrderingComposer,
    $$DailyPrayerRecordsTableAnnotationComposer,
    $$DailyPrayerRecordsTableCreateCompanionBuilder,
    $$DailyPrayerRecordsTableUpdateCompanionBuilder,
    (DailyPrayerRecord, $$DailyPrayerRecordsTableReferences),
    DailyPrayerRecord,
    PrefetchHooks Function({bool memberId, bool qazaCompletionEventsRefs})>;
typedef $$QazaCompletionEventsTableCreateCompanionBuilder
    = QazaCompletionEventsCompanion Function({
  Value<int> id,
  required String memberId,
  required PrayerType prayerType,
  Value<DateTime> completedAt,
  Value<int?> sourceDailyRecordId,
});
typedef $$QazaCompletionEventsTableUpdateCompanionBuilder
    = QazaCompletionEventsCompanion Function({
  Value<int> id,
  Value<String> memberId,
  Value<PrayerType> prayerType,
  Value<DateTime> completedAt,
  Value<int?> sourceDailyRecordId,
});

final class $$QazaCompletionEventsTableReferences extends BaseReferences<
    _$AppDatabase, $QazaCompletionEventsTable, QazaCompletionEvent> {
  $$QazaCompletionEventsTableReferences(
      super.$_db, super.$_table, super.$_typedResult);

  static $MembersTable _memberIdTable(_$AppDatabase db) =>
      db.members.createAlias('qaza_completion_events__member_id__members__id');

  $$MembersTableProcessedTableManager get memberId {
    final $_column = $_itemColumn<String>('member_id')!;

    final manager = $$MembersTableTableManager($_db, $_db.members)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_memberIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static $DailyPrayerRecordsTable _sourceDailyRecordIdTable(_$AppDatabase db) =>
      db.dailyPrayerRecords.createAlias(
          'qaza_completion_events__source_daily_record_id__daily_prayer_records__id');

  $$DailyPrayerRecordsTableProcessedTableManager? get sourceDailyRecordId {
    final $_column = $_itemColumn<int>('source_daily_record_id');
    if ($_column == null) return null;
    final manager =
        $$DailyPrayerRecordsTableTableManager($_db, $_db.dailyPrayerRecords)
            .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_sourceDailyRecordIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$QazaCompletionEventsTableFilterComposer
    extends Composer<_$AppDatabase, $QazaCompletionEventsTable> {
  $$QazaCompletionEventsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnWithTypeConverterFilters<PrayerType, PrayerType, String>
      get prayerType => $composableBuilder(
          column: $table.prayerType,
          builder: (column) => ColumnWithTypeConverterFilters(column));

  ColumnFilters<DateTime> get completedAt => $composableBuilder(
      column: $table.completedAt, builder: (column) => ColumnFilters(column));

  $$MembersTableFilterComposer get memberId {
    final $$MembersTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.memberId,
        referencedTable: $db.members,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$MembersTableFilterComposer(
              $db: $db,
              $table: $db.members,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$DailyPrayerRecordsTableFilterComposer get sourceDailyRecordId {
    final $$DailyPrayerRecordsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.sourceDailyRecordId,
        referencedTable: $db.dailyPrayerRecords,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$DailyPrayerRecordsTableFilterComposer(
              $db: $db,
              $table: $db.dailyPrayerRecords,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$QazaCompletionEventsTableOrderingComposer
    extends Composer<_$AppDatabase, $QazaCompletionEventsTable> {
  $$QazaCompletionEventsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get prayerType => $composableBuilder(
      column: $table.prayerType, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get completedAt => $composableBuilder(
      column: $table.completedAt, builder: (column) => ColumnOrderings(column));

  $$MembersTableOrderingComposer get memberId {
    final $$MembersTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.memberId,
        referencedTable: $db.members,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$MembersTableOrderingComposer(
              $db: $db,
              $table: $db.members,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$DailyPrayerRecordsTableOrderingComposer get sourceDailyRecordId {
    final $$DailyPrayerRecordsTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.sourceDailyRecordId,
        referencedTable: $db.dailyPrayerRecords,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$DailyPrayerRecordsTableOrderingComposer(
              $db: $db,
              $table: $db.dailyPrayerRecords,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$QazaCompletionEventsTableAnnotationComposer
    extends Composer<_$AppDatabase, $QazaCompletionEventsTable> {
  $$QazaCompletionEventsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumnWithTypeConverter<PrayerType, String> get prayerType =>
      $composableBuilder(
          column: $table.prayerType, builder: (column) => column);

  GeneratedColumn<DateTime> get completedAt => $composableBuilder(
      column: $table.completedAt, builder: (column) => column);

  $$MembersTableAnnotationComposer get memberId {
    final $$MembersTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.memberId,
        referencedTable: $db.members,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$MembersTableAnnotationComposer(
              $db: $db,
              $table: $db.members,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$DailyPrayerRecordsTableAnnotationComposer get sourceDailyRecordId {
    final $$DailyPrayerRecordsTableAnnotationComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.sourceDailyRecordId,
            referencedTable: $db.dailyPrayerRecords,
            getReferencedColumn: (t) => t.id,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$DailyPrayerRecordsTableAnnotationComposer(
                  $db: $db,
                  $table: $db.dailyPrayerRecords,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return composer;
  }
}

class $$QazaCompletionEventsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $QazaCompletionEventsTable,
    QazaCompletionEvent,
    $$QazaCompletionEventsTableFilterComposer,
    $$QazaCompletionEventsTableOrderingComposer,
    $$QazaCompletionEventsTableAnnotationComposer,
    $$QazaCompletionEventsTableCreateCompanionBuilder,
    $$QazaCompletionEventsTableUpdateCompanionBuilder,
    (QazaCompletionEvent, $$QazaCompletionEventsTableReferences),
    QazaCompletionEvent,
    PrefetchHooks Function({bool memberId, bool sourceDailyRecordId})> {
  $$QazaCompletionEventsTableTableManager(
      _$AppDatabase db, $QazaCompletionEventsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$QazaCompletionEventsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$QazaCompletionEventsTableOrderingComposer(
                  $db: db, $table: table),
          createComputedFieldComposer: () =>
              $$QazaCompletionEventsTableAnnotationComposer(
                  $db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> memberId = const Value.absent(),
            Value<PrayerType> prayerType = const Value.absent(),
            Value<DateTime> completedAt = const Value.absent(),
            Value<int?> sourceDailyRecordId = const Value.absent(),
          }) =>
              QazaCompletionEventsCompanion(
            id: id,
            memberId: memberId,
            prayerType: prayerType,
            completedAt: completedAt,
            sourceDailyRecordId: sourceDailyRecordId,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String memberId,
            required PrayerType prayerType,
            Value<DateTime> completedAt = const Value.absent(),
            Value<int?> sourceDailyRecordId = const Value.absent(),
          }) =>
              QazaCompletionEventsCompanion.insert(
            id: id,
            memberId: memberId,
            prayerType: prayerType,
            completedAt: completedAt,
            sourceDailyRecordId: sourceDailyRecordId,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$QazaCompletionEventsTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: (
              {memberId = false, sourceDailyRecordId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
                  T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic>>(state) {
                if (memberId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.memberId,
                    referencedTable: $$QazaCompletionEventsTableReferences
                        ._memberIdTable(db),
                    referencedColumn: $$QazaCompletionEventsTableReferences
                        ._memberIdTable(db)
                        .id,
                  ) as T;
                }
                if (sourceDailyRecordId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.sourceDailyRecordId,
                    referencedTable: $$QazaCompletionEventsTableReferences
                        ._sourceDailyRecordIdTable(db),
                    referencedColumn: $$QazaCompletionEventsTableReferences
                        ._sourceDailyRecordIdTable(db)
                        .id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ));
}

typedef $$QazaCompletionEventsTableProcessedTableManager
    = ProcessedTableManager<
        _$AppDatabase,
        $QazaCompletionEventsTable,
        QazaCompletionEvent,
        $$QazaCompletionEventsTableFilterComposer,
        $$QazaCompletionEventsTableOrderingComposer,
        $$QazaCompletionEventsTableAnnotationComposer,
        $$QazaCompletionEventsTableCreateCompanionBuilder,
        $$QazaCompletionEventsTableUpdateCompanionBuilder,
        (QazaCompletionEvent, $$QazaCompletionEventsTableReferences),
        QazaCompletionEvent,
        PrefetchHooks Function({bool memberId, bool sourceDailyRecordId})>;
typedef $$RewardsTableCreateCompanionBuilder = RewardsCompanion Function({
  Value<int> id,
  required String name,
  Value<String> description,
  required int pointsThreshold,
  Value<String?> createdByMemberId,
  Value<DateTime> createdAt,
  Value<bool> isActive,
});
typedef $$RewardsTableUpdateCompanionBuilder = RewardsCompanion Function({
  Value<int> id,
  Value<String> name,
  Value<String> description,
  Value<int> pointsThreshold,
  Value<String?> createdByMemberId,
  Value<DateTime> createdAt,
  Value<bool> isActive,
});

final class $$RewardsTableReferences
    extends BaseReferences<_$AppDatabase, $RewardsTable, Reward> {
  $$RewardsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $MembersTable _createdByMemberIdTable(_$AppDatabase db) =>
      db.members.createAlias('rewards__created_by_member_id__members__id');

  $$MembersTableProcessedTableManager? get createdByMemberId {
    final $_column = $_itemColumn<String>('created_by_member_id');
    if ($_column == null) return null;
    final manager = $$MembersTableTableManager($_db, $_db.members)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_createdByMemberIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$RewardsTableFilterComposer
    extends Composer<_$AppDatabase, $RewardsTable> {
  $$RewardsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get description => $composableBuilder(
      column: $table.description, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get pointsThreshold => $composableBuilder(
      column: $table.pointsThreshold,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get isActive => $composableBuilder(
      column: $table.isActive, builder: (column) => ColumnFilters(column));

  $$MembersTableFilterComposer get createdByMemberId {
    final $$MembersTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.createdByMemberId,
        referencedTable: $db.members,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$MembersTableFilterComposer(
              $db: $db,
              $table: $db.members,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$RewardsTableOrderingComposer
    extends Composer<_$AppDatabase, $RewardsTable> {
  $$RewardsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get description => $composableBuilder(
      column: $table.description, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get pointsThreshold => $composableBuilder(
      column: $table.pointsThreshold,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get isActive => $composableBuilder(
      column: $table.isActive, builder: (column) => ColumnOrderings(column));

  $$MembersTableOrderingComposer get createdByMemberId {
    final $$MembersTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.createdByMemberId,
        referencedTable: $db.members,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$MembersTableOrderingComposer(
              $db: $db,
              $table: $db.members,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$RewardsTableAnnotationComposer
    extends Composer<_$AppDatabase, $RewardsTable> {
  $$RewardsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
      column: $table.description, builder: (column) => column);

  GeneratedColumn<int> get pointsThreshold => $composableBuilder(
      column: $table.pointsThreshold, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<bool> get isActive =>
      $composableBuilder(column: $table.isActive, builder: (column) => column);

  $$MembersTableAnnotationComposer get createdByMemberId {
    final $$MembersTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.createdByMemberId,
        referencedTable: $db.members,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$MembersTableAnnotationComposer(
              $db: $db,
              $table: $db.members,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$RewardsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $RewardsTable,
    Reward,
    $$RewardsTableFilterComposer,
    $$RewardsTableOrderingComposer,
    $$RewardsTableAnnotationComposer,
    $$RewardsTableCreateCompanionBuilder,
    $$RewardsTableUpdateCompanionBuilder,
    (Reward, $$RewardsTableReferences),
    Reward,
    PrefetchHooks Function({bool createdByMemberId})> {
  $$RewardsTableTableManager(_$AppDatabase db, $RewardsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$RewardsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$RewardsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$RewardsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> name = const Value.absent(),
            Value<String> description = const Value.absent(),
            Value<int> pointsThreshold = const Value.absent(),
            Value<String?> createdByMemberId = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<bool> isActive = const Value.absent(),
          }) =>
              RewardsCompanion(
            id: id,
            name: name,
            description: description,
            pointsThreshold: pointsThreshold,
            createdByMemberId: createdByMemberId,
            createdAt: createdAt,
            isActive: isActive,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String name,
            Value<String> description = const Value.absent(),
            required int pointsThreshold,
            Value<String?> createdByMemberId = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<bool> isActive = const Value.absent(),
          }) =>
              RewardsCompanion.insert(
            id: id,
            name: name,
            description: description,
            pointsThreshold: pointsThreshold,
            createdByMemberId: createdByMemberId,
            createdAt: createdAt,
            isActive: isActive,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) =>
                  (e.readTable(table), $$RewardsTableReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: ({createdByMemberId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
                  T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic>>(state) {
                if (createdByMemberId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.createdByMemberId,
                    referencedTable:
                        $$RewardsTableReferences._createdByMemberIdTable(db),
                    referencedColumn:
                        $$RewardsTableReferences._createdByMemberIdTable(db).id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ));
}

typedef $$RewardsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $RewardsTable,
    Reward,
    $$RewardsTableFilterComposer,
    $$RewardsTableOrderingComposer,
    $$RewardsTableAnnotationComposer,
    $$RewardsTableCreateCompanionBuilder,
    $$RewardsTableUpdateCompanionBuilder,
    (Reward, $$RewardsTableReferences),
    Reward,
    PrefetchHooks Function({bool createdByMemberId})>;
typedef $$HouseholdSettingsTableCreateCompanionBuilder
    = HouseholdSettingsCompanion Function({
  Value<int> id,
  required String cityId,
  required String calculationMethod,
  Value<String> madhab,
  required String masterPinHash,
  required String masterPinSalt,
  Value<DateTime?> lastProcessedDate,
  Value<int> streakGraceMinutes,
});
typedef $$HouseholdSettingsTableUpdateCompanionBuilder
    = HouseholdSettingsCompanion Function({
  Value<int> id,
  Value<String> cityId,
  Value<String> calculationMethod,
  Value<String> madhab,
  Value<String> masterPinHash,
  Value<String> masterPinSalt,
  Value<DateTime?> lastProcessedDate,
  Value<int> streakGraceMinutes,
});

class $$HouseholdSettingsTableFilterComposer
    extends Composer<_$AppDatabase, $HouseholdSettingsTable> {
  $$HouseholdSettingsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get cityId => $composableBuilder(
      column: $table.cityId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get calculationMethod => $composableBuilder(
      column: $table.calculationMethod,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get madhab => $composableBuilder(
      column: $table.madhab, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get masterPinHash => $composableBuilder(
      column: $table.masterPinHash, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get masterPinSalt => $composableBuilder(
      column: $table.masterPinSalt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get lastProcessedDate => $composableBuilder(
      column: $table.lastProcessedDate,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get streakGraceMinutes => $composableBuilder(
      column: $table.streakGraceMinutes,
      builder: (column) => ColumnFilters(column));
}

class $$HouseholdSettingsTableOrderingComposer
    extends Composer<_$AppDatabase, $HouseholdSettingsTable> {
  $$HouseholdSettingsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get cityId => $composableBuilder(
      column: $table.cityId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get calculationMethod => $composableBuilder(
      column: $table.calculationMethod,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get madhab => $composableBuilder(
      column: $table.madhab, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get masterPinHash => $composableBuilder(
      column: $table.masterPinHash,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get masterPinSalt => $composableBuilder(
      column: $table.masterPinSalt,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get lastProcessedDate => $composableBuilder(
      column: $table.lastProcessedDate,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get streakGraceMinutes => $composableBuilder(
      column: $table.streakGraceMinutes,
      builder: (column) => ColumnOrderings(column));
}

class $$HouseholdSettingsTableAnnotationComposer
    extends Composer<_$AppDatabase, $HouseholdSettingsTable> {
  $$HouseholdSettingsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get cityId =>
      $composableBuilder(column: $table.cityId, builder: (column) => column);

  GeneratedColumn<String> get calculationMethod => $composableBuilder(
      column: $table.calculationMethod, builder: (column) => column);

  GeneratedColumn<String> get madhab =>
      $composableBuilder(column: $table.madhab, builder: (column) => column);

  GeneratedColumn<String> get masterPinHash => $composableBuilder(
      column: $table.masterPinHash, builder: (column) => column);

  GeneratedColumn<String> get masterPinSalt => $composableBuilder(
      column: $table.masterPinSalt, builder: (column) => column);

  GeneratedColumn<DateTime> get lastProcessedDate => $composableBuilder(
      column: $table.lastProcessedDate, builder: (column) => column);

  GeneratedColumn<int> get streakGraceMinutes => $composableBuilder(
      column: $table.streakGraceMinutes, builder: (column) => column);
}

class $$HouseholdSettingsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $HouseholdSettingsTable,
    HouseholdSetting,
    $$HouseholdSettingsTableFilterComposer,
    $$HouseholdSettingsTableOrderingComposer,
    $$HouseholdSettingsTableAnnotationComposer,
    $$HouseholdSettingsTableCreateCompanionBuilder,
    $$HouseholdSettingsTableUpdateCompanionBuilder,
    (
      HouseholdSetting,
      BaseReferences<_$AppDatabase, $HouseholdSettingsTable, HouseholdSetting>
    ),
    HouseholdSetting,
    PrefetchHooks Function()> {
  $$HouseholdSettingsTableTableManager(
      _$AppDatabase db, $HouseholdSettingsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$HouseholdSettingsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$HouseholdSettingsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$HouseholdSettingsTableAnnotationComposer(
                  $db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> cityId = const Value.absent(),
            Value<String> calculationMethod = const Value.absent(),
            Value<String> madhab = const Value.absent(),
            Value<String> masterPinHash = const Value.absent(),
            Value<String> masterPinSalt = const Value.absent(),
            Value<DateTime?> lastProcessedDate = const Value.absent(),
            Value<int> streakGraceMinutes = const Value.absent(),
          }) =>
              HouseholdSettingsCompanion(
            id: id,
            cityId: cityId,
            calculationMethod: calculationMethod,
            madhab: madhab,
            masterPinHash: masterPinHash,
            masterPinSalt: masterPinSalt,
            lastProcessedDate: lastProcessedDate,
            streakGraceMinutes: streakGraceMinutes,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String cityId,
            required String calculationMethod,
            Value<String> madhab = const Value.absent(),
            required String masterPinHash,
            required String masterPinSalt,
            Value<DateTime?> lastProcessedDate = const Value.absent(),
            Value<int> streakGraceMinutes = const Value.absent(),
          }) =>
              HouseholdSettingsCompanion.insert(
            id: id,
            cityId: cityId,
            calculationMethod: calculationMethod,
            madhab: madhab,
            masterPinHash: masterPinHash,
            masterPinSalt: masterPinSalt,
            lastProcessedDate: lastProcessedDate,
            streakGraceMinutes: streakGraceMinutes,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$HouseholdSettingsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $HouseholdSettingsTable,
    HouseholdSetting,
    $$HouseholdSettingsTableFilterComposer,
    $$HouseholdSettingsTableOrderingComposer,
    $$HouseholdSettingsTableAnnotationComposer,
    $$HouseholdSettingsTableCreateCompanionBuilder,
    $$HouseholdSettingsTableUpdateCompanionBuilder,
    (
      HouseholdSetting,
      BaseReferences<_$AppDatabase, $HouseholdSettingsTable, HouseholdSetting>
    ),
    HouseholdSetting,
    PrefetchHooks Function()>;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$MembersTableTableManager get members =>
      $$MembersTableTableManager(_db, _db.members);
  $$MemberBadgesTableTableManager get memberBadges =>
      $$MemberBadgesTableTableManager(_db, _db.memberBadges);
  $$DailyPrayerRecordsTableTableManager get dailyPrayerRecords =>
      $$DailyPrayerRecordsTableTableManager(_db, _db.dailyPrayerRecords);
  $$QazaCompletionEventsTableTableManager get qazaCompletionEvents =>
      $$QazaCompletionEventsTableTableManager(_db, _db.qazaCompletionEvents);
  $$RewardsTableTableManager get rewards =>
      $$RewardsTableTableManager(_db, _db.rewards);
  $$HouseholdSettingsTableTableManager get householdSettings =>
      $$HouseholdSettingsTableTableManager(_db, _db.householdSettings);
}
