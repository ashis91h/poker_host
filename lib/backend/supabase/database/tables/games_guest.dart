import '../database.dart';

class GamesGuestTable extends SupabaseTable<GamesGuestRow> {
  @override
  String get tableName => 'games_guest';

  @override
  GamesGuestRow createRow(Map<String, dynamic> data) => GamesGuestRow(data);
}

class GamesGuestRow extends SupabaseDataRow {
  GamesGuestRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => GamesGuestTable();

  String get id => getField<String>('id')!;
  set id(String value) => setField<String>('id', value);

  DateTime get createdAt => getField<DateTime>('created_at')!;
  set createdAt(DateTime value) => setField<DateTime>('created_at', value);

  String get hostId => getField<String>('host_id')!;
  set hostId(String value) => setField<String>('host_id', value);

  String get guestGameCode => getField<String>('guest_game_code')!;
  set guestGameCode(String value) => setField<String>('guest_game_code', value);

  int get buyInAmount => getField<int>('buy_in_amount')!;
  set buyInAmount(int value) => setField<int>('buy_in_amount', value);

  String get guestGameStatus => getField<String>('guest_game_status')!;
  set guestGameStatus(String value) =>
      setField<String>('guest_game_status', value);

  String? get settlementStatus => getField<String>('settlement_status');
  set settlementStatus(String? value) =>
      setField<String>('settlement_status', value);
}
