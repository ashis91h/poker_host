import '../database.dart';

class SettlementsGuestTable extends SupabaseTable<SettlementsGuestRow> {
  @override
  String get tableName => 'settlements_guest';

  @override
  SettlementsGuestRow createRow(Map<String, dynamic> data) =>
      SettlementsGuestRow(data);
}

class SettlementsGuestRow extends SupabaseDataRow {
  SettlementsGuestRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => SettlementsGuestTable();

  String get id => getField<String>('id')!;
  set id(String value) => setField<String>('id', value);

  DateTime? get createdAt => getField<DateTime>('created_at');
  set createdAt(DateTime? value) => setField<DateTime>('created_at', value);

  String get guestGameId => getField<String>('guest_game_id')!;
  set guestGameId(String value) => setField<String>('guest_game_id', value);

  String get fromPlayerId => getField<String>('from_player_id')!;
  set fromPlayerId(String value) => setField<String>('from_player_id', value);

  String get toPlayerId => getField<String>('to_player_id')!;
  set toPlayerId(String value) => setField<String>('to_player_id', value);

  int get amount => getField<int>('amount')!;
  set amount(int value) => setField<int>('amount', value);
}
