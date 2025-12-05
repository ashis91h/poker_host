// Automatic FlutterFlow imports
import '/backend/schema/structs/index.dart';
import '/backend/supabase/supabase.dart';
import '/actions/actions.dart' as action_blocks;
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom actions
import 'package:flutter/material.dart';
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'package:supabase_flutter/supabase_flutter.dart';

Future<bool> signInAnonymously() async {
  // Add your function code here!
  try {
    final supabase = Supabase.instance.client;
    await supabase.auth.signInAnonymously();
    // If successful, the current user session will be established.
    // FlutterFlow will detect this change in auth state.
    return true;
  } catch (e) {
    // Handle errors (e.g., network issues, feature not enabled in Supabase)
    print('Error signing in anonymously: $e');
    return false;
  }
}
