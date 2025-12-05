// ignore_for_file: unnecessary_getters_setters

import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class PlayerStandingDataTypeStruct extends BaseStruct {
  PlayerStandingDataTypeStruct({
    String? playerID,
    String? name,
    int? finalChips,
  })  : _playerID = playerID,
        _name = name,
        _finalChips = finalChips;

  // "playerID" field.
  String? _playerID;
  String get playerID => _playerID ?? '';
  set playerID(String? val) => _playerID = val;

  bool hasPlayerID() => _playerID != null;

  // "name" field.
  String? _name;
  String get name => _name ?? '';
  set name(String? val) => _name = val;

  bool hasName() => _name != null;

  // "finalChips" field.
  int? _finalChips;
  int get finalChips => _finalChips ?? 0;
  set finalChips(int? val) => _finalChips = val;

  void incrementFinalChips(int amount) => finalChips = finalChips + amount;

  bool hasFinalChips() => _finalChips != null;

  static PlayerStandingDataTypeStruct fromMap(Map<String, dynamic> data) =>
      PlayerStandingDataTypeStruct(
        playerID: data['playerID'] as String?,
        name: data['name'] as String?,
        finalChips: castToType<int>(data['finalChips']),
      );

  static PlayerStandingDataTypeStruct? maybeFromMap(dynamic data) => data is Map
      ? PlayerStandingDataTypeStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'playerID': _playerID,
        'name': _name,
        'finalChips': _finalChips,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'playerID': serializeParam(
          _playerID,
          ParamType.String,
        ),
        'name': serializeParam(
          _name,
          ParamType.String,
        ),
        'finalChips': serializeParam(
          _finalChips,
          ParamType.int,
        ),
      }.withoutNulls;

  static PlayerStandingDataTypeStruct fromSerializableMap(
          Map<String, dynamic> data) =>
      PlayerStandingDataTypeStruct(
        playerID: deserializeParam(
          data['playerID'],
          ParamType.String,
          false,
        ),
        name: deserializeParam(
          data['name'],
          ParamType.String,
          false,
        ),
        finalChips: deserializeParam(
          data['finalChips'],
          ParamType.int,
          false,
        ),
      );

  @override
  String toString() => 'PlayerStandingDataTypeStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is PlayerStandingDataTypeStruct &&
        playerID == other.playerID &&
        name == other.name &&
        finalChips == other.finalChips;
  }

  @override
  int get hashCode => const ListEquality().hash([playerID, name, finalChips]);
}

PlayerStandingDataTypeStruct createPlayerStandingDataTypeStruct({
  String? playerID,
  String? name,
  int? finalChips,
}) =>
    PlayerStandingDataTypeStruct(
      playerID: playerID,
      name: name,
      finalChips: finalChips,
    );
