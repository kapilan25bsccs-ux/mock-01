import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../domain/auth_state.dart';

class AuthNotifier extends Notifier<AuthState> {
  @override
  AuthState build() => const AuthState();

  Future<bool> login({
    required String email,
    required String password,
  }) async {
    state = state.copyWith(isLoading: true, clearError: true);
    await Future<void>.delayed(const Duration(milliseconds: 700));

    if (password.length < 6) {
      state = state.copyWith(
        isLoading: false,
        errorMessage: 'Invalid credentials. Please try again.',
      );
      return false;
    }

    final displayName = email.split('@').first;
    state = state.copyWith(
      isLoading: false,
      user: AuthUser(
        name: displayName,
        studentId: 'STU-2026',
        email: email.trim(),
        role: UserRole.student,
      ),
    );
    return true;
  }

  Future<bool> loginTeacher({
    required String email,
    required String password,
    required String facultyCode,
  }) async {
    state = state.copyWith(isLoading: true, clearError: true);
    await Future<void>.delayed(const Duration(milliseconds: 800));

    if (password.length < 8 || facultyCode.trim().toUpperCase() != 'FAC-2026') {
      state = state.copyWith(
        isLoading: false,
        errorMessage: 'Invalid teacher credentials or faculty code (use FAC-2026).',
      );
      return false;
    }

    final displayName = 'Prof. ${email.split('@').first}';
    state = state.copyWith(
      isLoading: false,
      user: AuthUser(
        name: displayName,
        studentId: facultyCode.trim().toUpperCase(),
        email: email.trim(),
        role: UserRole.teacher,
      ),
    );
    return true;
  }

  Future<bool> register({
    required String name,
    required String studentId,
    required String email,
    required String password,
  }) async {
    state = state.copyWith(isLoading: true, clearError: true);
    await Future<void>.delayed(const Duration(milliseconds: 700));

    state = state.copyWith(
      isLoading: false,
      user: AuthUser(
        name: name.trim(),
        studentId: studentId.trim().toUpperCase(),
        email: email.trim(),
      ),
    );
    return true;
  }

  void logout() {
    state = const AuthState();
  }
}

final authProvider = NotifierProvider<AuthNotifier, AuthState>(
  AuthNotifier.new,
);
