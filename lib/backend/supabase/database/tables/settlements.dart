import '../database.dart';

class SettlementsTable extends SupabaseTable<SettlementsRow> {
  @override
  String get tableName => 'settlements';

  @override
  SettlementsRow createRow(Map<String, dynamic> data) => SettlementsRow(data);
}

class SettlementsRow extends SupabaseDataRow {
  SettlementsRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => SettlementsTable();

  String get id => getField<String>('id')!;
  set id(String value) => setField<String>('id', value);

  DateTime? get createdAt => getField<DateTime>('created_at');
  set createdAt(DateTime? value) => setField<DateTime>('created_at', value);

  String get gameId => getField<String>('game_id')!;
  set gameId(String value) => setField<String>('game_id', value);

  String get fromPlayerId => getField<String>('from_player_id')!;
  set fromPlayerId(String value) => setField<String>('from_player_id', value);

  String get toPlayerId => getField<String>('to_player_id')!;
  set toPlayerId(String value) => setField<String>('to_player_id', value);

  int get amount => getField<int>('amount')!;
  set amount(int value) => setField<int>('amount', value);
}
