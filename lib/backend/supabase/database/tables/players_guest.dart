import '../database.dart';

class PlayersGuestTable extends SupabaseTable<PlayersGuestRow> {
  @override
  String get tableName => 'players_guest';

  @override
  PlayersGuestRow createRow(Map<String, dynamic> data) => PlayersGuestRow(data);
}

class PlayersGuestRow extends SupabaseDataRow {
  PlayersGuestRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => PlayersGuestTable();

  String get id => getField<String>('id')!;
  set id(String value) => setField<String>('id', value);

  DateTime get createdAt => getField<DateTime>('created_at')!;
  set createdAt(DateTime value) => setField<DateTime>('created_at', value);

  String get gameId => getField<String>('game_id')!;
  set gameId(String value) => setField<String>('game_id', value);

  int get buyInMultiple => getField<int>('buy_in_multiple')!;
  set buyInMultiple(int value) => setField<int>('buy_in_multiple', value);

  int? get finalStack => getField<int>('final_stack');
  set finalStack(int? value) => setField<int>('final_stack', value);

  String get playerStatus => getField<String>('player_status')!;
  set playerStatus(String value) => setField<String>('player_status', value);

  int? get netWinnings => getField<int>('net_winnings');
  set netWinnings(int? value) => setField<int>('net_winnings', value);

  String get guestPlayerName => getField<String>('guest_player_name')!;
  set guestPlayerName(String value) =>
      setField<String>('guest_player_name', value);

  String? get userId => getField<String>('user_id');
  set userId(String? value) => setField<String>('user_id', value);
}
