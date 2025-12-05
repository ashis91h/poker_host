import '/backend/api_requests/api_manager.dart';
import '/backend/schema/structs/index.dart';
import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';

Future calculateCurrentSum(BuildContext context) async {
  FFAppState().currentSumFinalChips = 0;
  for (int loop1Index = 0;
      loop1Index < FFAppState().finalStandingsGlobalStateVariable.length;
      loop1Index++) {
    final currentLoop1Item =
        FFAppState().finalStandingsGlobalStateVariable[loop1Index];
    FFAppState().currentSumFinalChips = FFAppState().currentSumFinalChips +
        valueOrDefault<int>(
          currentLoop1Item.finalChips,
          0,
        );
  }
}

Future calculateCurrentSumGuest(BuildContext context) async {
  FFAppState().CurrentSumFinalGuest = 0;
  for (int loop1Index = 0;
      loop1Index < FFAppState().finalStandingsGlobalStateVariable.length;
      loop1Index++) {
    final currentLoop1Item =
        FFAppState().finalStandingsGlobalStateVariable[loop1Index];
    FFAppState().CurrentSumFinalGuest =
        FFAppState().CurrentSumFinalGuest + currentLoop1Item.finalChips;
  }
}
