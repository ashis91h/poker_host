import '/auth/supabase_auth/auth_util.dart';
import '/backend/supabase/supabase.dart';
import '/components/lobby_bottom_sheet/lobby_bottom_sheet_widget.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'lobby_page_widget.dart' show LobbyPageWidget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:simple_gradient_text/simple_gradient_text.dart';

class LobbyPageModel extends FlutterFlowModel<LobbyPageWidget> {
  ///  Local state fields for this page.

  int? totalBuyInMultiple = 0;

  int? totalAmountOnTable = 0;

  int playersCount = 0;

  ///  State fields for stateful widgets in this page.

  Stream<List<GamesRow>>? columnSupabaseStream;
  Stream<List<PlayersRow>>? listViewSupabaseStream;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
