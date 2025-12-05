import '/auth/supabase_auth/auth_util.dart';
import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/upload_data.dart';
import 'dart:ui';
import 'profile_picbottom_sheet_widget.dart' show ProfilePicbottomSheetWidget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class ProfilePicbottomSheetModel
    extends FlutterFlowModel<ProfilePicbottomSheetWidget> {
  ///  State fields for stateful widgets in this component.

  bool isDataUploading_uploadData4qk = false;
  FFUploadedFile uploadedLocalFile_uploadData4qk =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');
  String uploadedFileUrl_uploadData4qk = '';

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
