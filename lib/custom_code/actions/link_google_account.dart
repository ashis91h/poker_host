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
import 'package:google_sign_in/google_sign_in.dart';

Future<String?> linkGoogleAccount() async {
  try {
    final supabase = Supabase.instance.client;

    // 0. Check if we are currently anonymous (Crucial for logic later)
    final String? oldUserId = supabase.auth.currentUser?.id;
    if (oldUserId == null) {
      return "No active session found";
    }

    // 1. Setup Google Sign In
    // REPLACE WITH YOUR WEB CLIENT ID
    const String webClientId = "YOUR_WEB_CLIENT_ID.apps.googleusercontent.com";

    final GoogleSignIn googleSignIn = GoogleSignIn(
      serverClientId: webClientId,
    );

    // 2. Trigger the Google Auth Flow
    final GoogleSignInAccount? googleUser = await googleSignIn.signIn();

    if (googleUser == null) {
      return "Cancelled by user";
    }

    // 3. Get Auth Tokens
    final GoogleSignInAuthentication googleAuth =
        await googleUser.authentication;
    final accessToken = googleAuth.accessToken;
    final idToken = googleAuth.idToken;

    if (accessToken == null || idToken == null) {
      return "Failed to get tokens from Google";
    }

    // 4. THE FIX: Use signInWithIdToken instead of linkIdentity
    // This tells Supabase: "Take these Google credentials. If this Google email
    // is new, attach it to the CURRENT Anonymous User. If it exists, log me into it."
    final AuthResponse response = await supabase.auth.signInWithIdToken(
      provider: OAuthProvider.google,
      idToken: idToken,
      accessToken: accessToken,
    );

    // 5. Check what happened
    final String? newUserId = response.user?.id;

    // Logic Check: Did the User ID change?
    // If ID stayed the same: SUCCESS (Anonymous account became Google account)
    // If ID changed: WARNING (We logged into an OLD existing account, and lost the guest data)

    if (newUserId == oldUserId) {
      // We successfully converted the guest to Google!
      // Now update the profile name/pic since the Trigger won't run on an update
      if (response.user != null) {
        await supabase.from('profiles').update({
          'email_id': googleUser.email,
          'profile_pic_URL': googleUser.photoUrl,
          'display_name': googleUser.displayName,
        }).eq('id', newUserId!);
      }
      return "Success";
    } else {
      // This Google email was ALREADY registered to a different account.
      // The user has been logged into that old account.
      // The previous "Guest Game" data is now orphaned in the old anonymous session.
      return "Switched to existing account";
    }
  } on AuthException catch (e) {
    return e.message;
  } catch (e) {
    return e.toString();
  }
}
