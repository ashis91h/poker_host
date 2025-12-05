import 'package:flutter/material.dart';
import '/backend/schema/structs/index.dart';
import '/backend/api_requests/api_manager.dart';
import 'backend/supabase/supabase.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'flutter_flow/flutter_flow_util.dart';

class FFAppState extends ChangeNotifier {
  static FFAppState _instance = FFAppState._internal();

  factory FFAppState() {
    return _instance;
  }

  FFAppState._internal();

  static void reset() {
    _instance = FFAppState._internal();
  }

  Future initializePersistedState() async {
    prefs = await SharedPreferences.getInstance();
    _safeInit(() {
      _UserName = prefs.getString('ff_UserName') ?? _UserName;
    });
  }

  void update(VoidCallback callback) {
    callback();
    notifyListeners();
  }

  late SharedPreferences prefs;

  List<PlayerStandingDataTypeStruct> _finalStandingsGlobalStateVariable = [];
  List<PlayerStandingDataTypeStruct> get finalStandingsGlobalStateVariable =>
      _finalStandingsGlobalStateVariable;
  set finalStandingsGlobalStateVariable(
      List<PlayerStandingDataTypeStruct> value) {
    _finalStandingsGlobalStateVariable = value;
  }

  void addToFinalStandingsGlobalStateVariable(
      PlayerStandingDataTypeStruct value) {
    finalStandingsGlobalStateVariable.add(value);
  }

  void removeFromFinalStandingsGlobalStateVariable(
      PlayerStandingDataTypeStruct value) {
    finalStandingsGlobalStateVariable.remove(value);
  }

  void removeAtIndexFromFinalStandingsGlobalStateVariable(int index) {
    finalStandingsGlobalStateVariable.removeAt(index);
  }

  void updateFinalStandingsGlobalStateVariableAtIndex(
    int index,
    PlayerStandingDataTypeStruct Function(PlayerStandingDataTypeStruct)
        updateFn,
  ) {
    finalStandingsGlobalStateVariable[index] =
        updateFn(_finalStandingsGlobalStateVariable[index]);
  }

  void insertAtIndexInFinalStandingsGlobalStateVariable(
      int index, PlayerStandingDataTypeStruct value) {
    finalStandingsGlobalStateVariable.insert(index, value);
  }

  int _currentSumFinalChips = 0;
  int get currentSumFinalChips => _currentSumFinalChips;
  set currentSumFinalChips(int value) {
    _currentSumFinalChips = value;
  }

  String _UserName = '';
  String get UserName => _UserName;
  set UserName(String value) {
    _UserName = value;
    prefs.setString('ff_UserName', value);
  }

  bool _NameBorderRed = false;
  bool get NameBorderRed => _NameBorderRed;
  set NameBorderRed(bool value) {
    _NameBorderRed = value;
  }

  bool _EmailBorderRed = false;
  bool get EmailBorderRed => _EmailBorderRed;
  set EmailBorderRed(bool value) {
    _EmailBorderRed = value;
  }

  bool _PasswordBorderRed = false;
  bool get PasswordBorderRed => _PasswordBorderRed;
  set PasswordBorderRed(bool value) {
    _PasswordBorderRed = value;
  }

  bool _ConfirmPasswordBorderRed = false;
  bool get ConfirmPasswordBorderRed => _ConfirmPasswordBorderRed;
  set ConfirmPasswordBorderRed(bool value) {
    _ConfirmPasswordBorderRed = value;
  }

  int _GuestBuyInAmount = 0;
  int get GuestBuyInAmount => _GuestBuyInAmount;
  set GuestBuyInAmount(int value) {
    _GuestBuyInAmount = value;
  }

  int _CurrentSumFinalGuest = 0;
  int get CurrentSumFinalGuest => _CurrentSumFinalGuest;
  set CurrentSumFinalGuest(int value) {
    _CurrentSumFinalGuest = value;
  }

  String _tempGuestID = '';
  String get tempGuestID => _tempGuestID;
  set tempGuestID(String value) {
    _tempGuestID = value;
  }
}

void _safeInit(Function() initializeField) {
  try {
    initializeField();
  } catch (_) {}
}

Future _safeInitAsync(Function() initializeField) async {
  try {
    await initializeField();
  } catch (_) {}
}
