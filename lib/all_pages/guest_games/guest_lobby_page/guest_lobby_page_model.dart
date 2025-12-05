import '/all_pages/guest_games/components/add_player_bottom_sheet_guest/add_player_bottom_sheet_guest_widget.dart';
import '/all_pages/guest_games/components/edit_buy_in_bottom_sheet_guest/edit_buy_in_bottom_sheet_guest_widget.dart';
import '/auth/supabase_auth/auth_util.dart';
import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/index.dart';
import 'guest_lobby_page_widget.dart' show GuestLobbyPageWidget;
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:simple_gradient_text/simple_gradient_text.dart';

class GuestLobbyPageModel extends FlutterFlowModel<GuestLobbyPageWidget> {
  ///  Local state fields for this page.

  int? totalBuyInmultiples = 0;

  int? playersCount = 0;

  int? totalAmountOnTable = 0;

  ///  State fields for stateful widgets in this page.

  Stream<List<PlayersGuestRow>>? guestLobbyPageSupabaseStream;
  // Stores action output result for [Backend Call - Query Rows] action in GuestLobbyPage widget.
  List<GamesGuestRow>? createdGame;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}

  /// Action blocks.
  Future logOut(BuildContext context) async {
    GoRouter.of(context).prepareAuthEvent();
    await authManager.signOut();
    GoRouter.of(context).clearRedirectLocation();

    context.goNamedAuth(LogInPageWidget.routeName, context.mounted);
  }
}
