import '../database.dart';

class ProfilesTable extends SupabaseTable<ProfilesRow> {
  @override
  String get tableName => 'profiles';

  @override
  ProfilesRow createRow(Map<String, dynamic> data) => ProfilesRow(data);
}

class ProfilesRow extends SupabaseDataRow {
  ProfilesRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => ProfilesTable();

  String get id => getField<String>('id')!;
  set id(String value) => setField<String>('id', value);

  DateTime get createdAt => getField<DateTime>('created_at')!;
  set createdAt(DateTime value) => setField<DateTime>('created_at', value);

  String get displayName => getField<String>('display_name')!;
  set displayName(String value) => setField<String>('display_name', value);

  int? get mobileNumber => getField<int>('mobile_number');
  set mobileNumber(int? value) => setField<int>('mobile_number', value);

  String? get emailId => getField<String>('email_id');
  set emailId(String? value) => setField<String>('email_id', value);

  String? get profilePicURL => getField<String>('profile_pic_URL');
  set profilePicURL(String? value) =>
      setField<String>('profile_pic_URL', value);

  String? get guestGameId => getField<String>('guest_game_id');
  set guestGameId(String? value) => setField<String>('guest_game_id', value);
}
