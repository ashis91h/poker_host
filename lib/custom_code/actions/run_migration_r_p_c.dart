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

Future runMigrationRPC(String? oldGuestId) async {
  // Check if we have an ID to migrate
  if (oldGuestId == null) return;

  final supabase = Supabase.instance.client;

  try {
    // This calls your SQL function 'migrate_guest_data'
    // It automatically sends the Auth Token of the currently logged-in Google User
    await supabase
        .rpc('migrate_guest_data', params: {'old_guest_id': oldGuestId});
  } catch (e) {
    print('Error running migration: $e');
    // Optional: Re-throw if you want to show the error in a snackbar
    throw e;
  }
}
