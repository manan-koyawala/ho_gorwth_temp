// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:udemy_x_ho_growth/screens/forgotpassword/bloc/auth_repository.dart';

// // Events
// abstract class ForgotPasswordEvent {}

// class ForgotPasswordRequested extends ForgotPasswordEvent {
//   final String email;
//   ForgotPasswordRequested(this.email);
// }

// // States
// abstract class ForgotPasswordState {}

// class ForgotPasswordInitial extends ForgotPasswordState {}

// class ForgotPasswordLoading extends ForgotPasswordState {}

// class ForgotPasswordSuccess extends ForgotPasswordState {
//   final String message;
//   ForgotPasswordSuccess(this.message);
// }

// class ForgotPasswordFailure extends ForgotPasswordState {
//   final String error;
//   ForgotPasswordFailure(this.error);
// }

// // Bloc
// class ForgotPasswordBloc
//     extends Bloc<ForgotPasswordEvent, ForgotPasswordState> {
//   final AuthRepository authRepository;

//   ForgotPasswordBloc(this.authRepository) : super(ForgotPasswordInitial()) {
//     on<ForgotPasswordRequested>(_onForgotPasswordRequested);
//   }

//   Future<void> _onForgotPasswordRequested(
//       ForgotPasswordRequested event, Emitter<ForgotPasswordState> emit) async {
//     emit(ForgotPasswordLoading());

//     try {
//       final response = await authRepository.requestPasswordReset(event.email);

//       if (response.toLowerCase().contains("no account found")) {
//         emit(ForgotPasswordFailure(
//             "No account found. Please register or check the email entered."));
//       } else {
//         emit(ForgotPasswordSuccess(
//             "A password reset link has been sent to your email."));
//       }
//     } catch (e) {
//       emit(ForgotPasswordFailure("An error occurred. Please try again."));
//     }
//   }
// }

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';

import 'package:udemy_x_ho_growth/screens/forgotpassword/bloc/auth_repository.dart';

// ---- EVENTS ---- //
abstract class ForgotPasswordEvent extends Equatable {
  @override
  List<Object> get props => [];
}

class ForgotPasswordRequested extends ForgotPasswordEvent {
  final String email;

  ForgotPasswordRequested(this.email);

  @override
  List<Object> get props => [email];
}

// ---- STATES ---- //
abstract class ForgotPasswordState extends Equatable {
  @override
  List<Object> get props => [];
}

class ForgotPasswordInitial extends ForgotPasswordState {}

class ForgotPasswordLoading extends ForgotPasswordState {}

class ForgotPasswordSuccess extends ForgotPasswordState {
  final String message;
  ForgotPasswordSuccess(this.message);

  @override
  List<Object> get props => [message];
}

class ForgotPasswordFailure extends ForgotPasswordState {
  final String error;
  ForgotPasswordFailure(this.error);

  @override
  List<Object> get props => [error];
}

// ---- BLOC ---- //
class ForgotPasswordBloc
    extends Bloc<ForgotPasswordEvent, ForgotPasswordState> {
  final AuthRepository authRepository;

  ForgotPasswordBloc(this.authRepository) : super(ForgotPasswordInitial()) {
    on<ForgotPasswordRequested>((event, emit) async {
      emit(ForgotPasswordLoading());
      try {
        final message = await authRepository.requestPasswordReset(event.email);
        emit(ForgotPasswordSuccess(message));
      } catch (e) {
        emit(ForgotPasswordFailure(e.toString()));
      }
    });
  }
}
