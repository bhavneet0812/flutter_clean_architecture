import 'package:flutter_bloc/flutter_bloc.dart';
import 'auth_state.dart';

/// Auth CuBit
class AuthCubit extends Cubit<AuthState> {
  AuthCubit() : super(AuthInitial());

  Future<void> login(String email, String password) async {
    emit(AuthLoading());
    try {
      // Implement login logic
      emit(AuthSuccess('Login successful'));
    } catch (e) {
      emit(AuthError(e.toString()));
    }
  }

  Future<void> logout() async {
    emit(AuthLoading());
    try {
      // Implement logout logic
      emit(AuthSuccess('Logout successful'));
    } catch (e) {
      emit(AuthError(e.toString()));
    }
  }
}
