import '../database.dart';

class GamesTable extends SupabaseTable<GamesRow> {
  @override
  String get tableName => 'games';

  @override
  GamesRow createRow(Map<String, dynamic> data) => GamesRow(data);
}

class GamesRow extends SupabaseDataRow {
  GamesRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => GamesTable();

  String get id => getField<String>('id')!;
  set id(String value) => setField<String>('id', value);

  DateTime get createdAt => getField<DateTime>('created_at')!;
  set createdAt(DateTime value) => setField<DateTime>('created_at', value);

  String get hostId => getField<String>('host_id')!;
  set hostId(String value) => setField<String>('host_id', value);

  String get gameCode => getField<String>('game_code')!;
  set gameCode(String value) => setField<String>('game_code', value);

  int get buyInAmount => getField<int>('buy_in_amount')!;
  set buyInAmount(int value) => setField<int>('buy_in_amount', value);

  String get status => getField<String>('status')!;
  set status(String value) => setField<String>('status', value);

  String? get settlementStatus => getField<String>('settlement_status');
  set settlementStatus(String? value) =>
      setField<String>('settlement_status', value);
}
