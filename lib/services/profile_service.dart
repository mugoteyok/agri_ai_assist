import 'package:flutter/foundation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class ProfileService {
  final SupabaseClient _supabase = Supabase.instance.client;

  Future<Map<String, dynamic>?> getProfile() async {
    try {
      final user = _supabase.auth.currentUser;

      // ============================
      // DEBUG AUTH USER
      // ============================

      debugPrint("========== PROFILE DEBUG ==========");

      debugPrint("CURRENT AUTH USER:");

      debugPrint("ID: ${user?.id}");

      debugPrint("EMAIL: ${user?.email}");

      if (user == null) {
        debugPrint("No authenticated user found");

        return null;
      }

      final response = await _supabase
          .from('profiles')
          .select()
          .eq('id', user.id)
          .maybeSingle();

      // ============================
      // DEBUG PROFILE RESPONSE
      // ============================

      debugPrint("PROFILE RESPONSE: $response");

      if (response == null) {
        debugPrint("No profile record found for user: ${user.id}");

        return null;
      }

      return response;
    } catch (e) {
      debugPrint("Profile loading error: $e");

      return null;
    }
  }

  // Logout farmer

  Future<void> logout() async {
    try {
      await _supabase.auth.signOut();

      debugPrint("SUPABASE USER SIGNED OUT");
    } catch (e) {
      debugPrint("Logout error: $e");
    }
  }
}
