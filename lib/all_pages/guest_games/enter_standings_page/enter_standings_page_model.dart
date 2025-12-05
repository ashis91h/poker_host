import '/all_pages/guest_games/components/player_standing_input/player_standing_input_widget.dart';
import '/backend/api_requests/api_calls.dart';
import '/backend/schema/structs/index.dart';
import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/index.dart';
import 'enter_standings_page_widget.dart' show EnterStandingsPageWidget;
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class EnterStandingsPageModel
    extends FlutterFlowModel<EnterStandingsPageWidget> {
  ///  Local state fields for this page.
  /// Sum of the final amounts entered
  int? currentSum = 0;

  /// Current Sum minus total amount on table
  int? balance = 0;

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Backend Call - Query Rows] action in EnterStandingsPage widget.
  List<PlayersGuestRow>? guestPlayerList;
  // Models for PlayerStandingInput dynamic component.
  late FlutterFlowDynamicModels<PlayerStandingInputModel>
      playerStandingInputModels;

  @override
  void initState(BuildContext context) {
    playerStandingInputModels =
        FlutterFlowDynamicModels(() => PlayerStandingInputModel());
  }

  @override
  void dispose() {
    playerStandingInputModels.dispose();
  }
}
