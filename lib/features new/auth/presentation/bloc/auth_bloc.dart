import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:isd_application/features%20new/auth/domain/usecases/sign_out.dart';
import 'package:isd_application/shared/entities/my_user.dart';
import 'package:isd_application/features%20new/auth/domain/usecases/watch_auth.dart';

part 'auth_event.dart';
part 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final WatchAuth watchAuth;
  final SignOut signOut;
  StreamSubscription<MyUser?>? _authSubscription;
  AuthBloc(this.watchAuth, this.signOut) : super(AuthInitial()) {
    on<AuthStarted>(_onAuthStartedEvent);
    on<Logout>(_logout);
  }
  Future<void> _onAuthStartedEvent(
    AuthStarted event,
    Emitter<AuthState> emit,
  ) async {
    await emit.forEach<MyUser?>(
      watchAuth(),
      onData: (user) => user != null ? AuthSuccess(user) : AuthError(),
    );
  }

  Future<void> _logout(Logout event, Emitter<AuthState> emit) async {
    await signOut();
  }

  @override
  Future<void> close() {
    _authSubscription?.cancel();
    return super.close();
  }
}
