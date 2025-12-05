import '/auth/supabase_auth/auth_util.dart';
import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/index.dart';
import 'create_game_page_widget.dart' show CreateGamePageWidget;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class CreateGamePageModel extends FlutterFlowModel<CreateGamePageWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for BuyInAmount widget.
  FocusNode? buyInAmountFocusNode;
  TextEditingController? buyInAmountTextController;
  String? Function(BuildContext, String?)? buyInAmountTextControllerValidator;
  // Stores action output result for [Backend Call - Insert Row] action in CreateGame widget.
  GamesGuestRow? gameCreated;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    buyInAmountFocusNode?.dispose();
    buyInAmountTextController?.dispose();
  }
}
