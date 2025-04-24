import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:new_flutter_interview/features/auth/data/datasources/remote/remote_datasource.dart';
import 'package:new_flutter_interview/features/auth/domain/entities/user_model.dart';

part 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  final RemoteDatasource _datasource;
  AuthCubit(this._datasource) : super(AuthInitial());

  Future<void> login({required String email, required String password}) async {
    emit(AuthLoading());
    try {
      final user = await _datasource.login(email: email, password: password);
      emit(AuthSuccess(user));
    } catch (e) {
      emit(AuthError(e.toString()));
    }
  }

  Future<void> getUser() async {
    emit(AuthLoading());
    try {
      final user = await _datasource.getUser();
      emit(AuthSuccess(user));
    } catch (e) {
      emit(AuthError(e.toString()));
    }
  }
}
