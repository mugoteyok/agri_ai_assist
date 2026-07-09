import 'package:supabase_flutter/supabase_flutter.dart';

class AuthService {
  final SupabaseClient _supabase = Supabase.instance.client;

  // REGISTER FARMER
  Future<AuthResponse> registerFarmer({
    required String email,
    required String password,
    required String name,
    required String region,
    required String farmSize,
  }) async {
    // Create Supabase Auth account
    final response = await _supabase.auth.signUp(
      email: email,
      password: password,
    );

    final user = response.user;

    if (user == null) {
      throw Exception("Registration failed");
    }

    // Create farmer profile
    await _supabase.from('profiles').insert({
      'id': user.id,
      'name': name,
      'email': email,
      'region': region,
      'farm_size': farmSize,
      'created_at': DateTime.now().toIso8601String(),
    });

    return response;
  }


  // LOGIN FARMER
  Future<AuthResponse> loginFarmer({
    required String email,
    required String password,
  }) async {

    final response = await _supabase.auth.signInWithPassword(
      email: email,
      password: password,
    );

    return response;
  }


  // LOGOUT
  Future<void> logout() async {
    await _supabase.auth.signOut();
  }


  // CURRENT USER
  User? get currentUser {
    return _supabase.auth.currentUser;
  }
}