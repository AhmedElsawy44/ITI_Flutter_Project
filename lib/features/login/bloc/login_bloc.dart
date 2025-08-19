import 'package:iti_flutter_projec/core/constants/imports.dart';

class LoginBloc extends Bloc<LoginEvent, LoginState> {
  final FirebaseAuth _firebaseAuth;
  final GoogleSignIn _googleSignIn;

  LoginBloc({required FirebaseAuth firebaseAuth, GoogleSignIn? googleSignIn})
    : _firebaseAuth = firebaseAuth,
      _googleSignIn = googleSignIn ?? GoogleSignIn(),
      super(const LoginState()) {
    on<LoginEmailChanged>(_onEmailChanged);
    on<LoginPasswordChanged>(_onPasswordChanged);
    on<LoginSubmitted>(_onSubmitted);
    on<LoginWithGoogle>(_onLoginWithGoogle);
  }

  void _onEmailChanged(LoginEmailChanged event, Emitter<LoginState> emit) {
    emit(state.copyWith(email: event.email, errorMessage: null));
  }

  void _onPasswordChanged(
    LoginPasswordChanged event,
    Emitter<LoginState> emit,
  ) {
    emit(state.copyWith(password: event.password, errorMessage: null));
  }

  Future<void> _onSubmitted(
    LoginSubmitted event,
    Emitter<LoginState> emit,
  ) async {
    if (state.isFormFilled == false) {
      emit(
        state.copyWith(
          isLoading: false,
          errorMessage: 'Please fill in all fields.',
        ),
      );

      return;
    }

    if (state.isEmailValid == false) {
      emit(
        state.copyWith(isLoading: false, errorMessage: 'Invalid email format.'),
      );

      return;
    }
    if (state.isPasswordValid == false) {
      emit(
        state.copyWith(
          isLoading: false,
          errorMessage: 'Password must be at least 6 characters.',
        ),
      );
      return;
    }

    if (!state.isValid) {
      emit(
        state.copyWith(
          isLoading: false,
          errorMessage: 'Please fill in all fields correctly.',
        ),
      );
      return;
    }

    emit(state.copyWith(isLoading: true, errorMessage: null, isSuccess: false));

    try {
      await _firebaseAuth.signInWithEmailAndPassword(
        email: state.email,
        password: state.password,
      );

      emit(state.copyWith(isLoading: false, isSuccess: true));
    } on FirebaseAuthException catch (e) {
      emit(
        state.copyWith(
          isLoading: false,
          errorMessage: e.message ?? 'Authentication failed',
          isSuccess: false,
        ),
      );
    } catch (_) {
      emit(
        state.copyWith(
          isLoading: false,
          errorMessage: 'An unexpected error occurred',
          isSuccess: false,
        ),
      );
    }
  }

  Future<void> _onLoginWithGoogle(
    LoginWithGoogle event,
    Emitter<LoginState> emit,
  ) async {
    emit(state.copyWith(isSubmitted: true, isSuccess: false, errorMessage: ''));

    try {
      final GoogleSignInAccount? googleUser = await _googleSignIn.signIn();

      if (googleUser == null) {
        emit(
          state.copyWith(
            isSubmitted: false,
            isSuccess: false,
            errorMessage: "Google sign-in was cancelled",
          ),
        );
        return;
      }

      final GoogleSignInAuthentication googleAuth =
          await googleUser.authentication;

      final credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );
      await _firebaseAuth.signInWithCredential(credential);

      emit(state.copyWith(isSubmitted: false, isSuccess: true));
    } on FirebaseAuthException catch (e) {
      emit(
        state.copyWith(
          isSubmitted: false,
          isSuccess: false,
          errorMessage: e.message,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          isSubmitted: false,
          isSuccess: false,
          errorMessage: e.toString(),
        ),
      );
    }
  }
}
