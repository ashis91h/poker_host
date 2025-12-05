import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'join_game_page_widget.dart' show JoinGamePageWidget;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class JoinGamePageModel extends FlutterFlowModel<JoinGamePageWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for GameCode widget.
  FocusNode? gameCodeFocusNode;
  TextEditingController? gameCodeTextController;
  String? Function(BuildContext, String?)? gameCodeTextControllerValidator;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    gameCodeFocusNode?.dispose();
    gameCodeTextController?.dispose();
  }
}
