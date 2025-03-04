// // import 'package:flutter_bloc/flutter_bloc.dart';
// // import 'package:udemy_x_ho_growth/screens/forgotpassword/bloc/auth_repository.dart';

// // abstract class VerificationEvent {}

// // class VerifyOtpSubmitted extends VerificationEvent {
// //   final String otp;
// //   final String newPassword;
// //   final String confirmPassword;
// //   VerifyOtpSubmitted(this.otp, this.newPassword, this.confirmPassword);
// // }

// // abstract class VerificationState {}

// // class VerificationInitial extends VerificationState {}

// // class VerificationLoading extends VerificationState {}

// // class VerificationSuccess extends VerificationState {
// //   final String message;
// //   VerificationSuccess(this.message);
// // }

// // class VerificationFailure extends VerificationState {
// //   final String error;
// //   VerificationFailure(this.error);
// // }

// // class VerificationBloc extends Bloc<VerificationEvent, VerificationState> {
// //   final AuthRepository authRepository;

// //   VerificationBloc(this.authRepository) : super(VerificationInitial()) {
// //     on<VerifyOtpSubmitted>((event, emit) async {
// //       emit(VerificationLoading());
// //       try {
// //         final message = await authRepository.verifyOtpAndResetPassword(
// //           event.otp,
// //           event.newPassword,
// //           event.confirmPassword,
// //         );
// //         emit(VerificationSuccess(message));
// //       } catch (e) {
// //         emit(VerificationFailure(e.toString()));
// //       }
// //     });
// //   }
// // }

// import 'package:bloc/bloc.dart';
// import 'package:equatable/equatable.dart';
// import 'package:udemy_x_ho_growth/screens/forgotpassword/bloc/auth_repository.dart';

// // Events
// abstract class VerificationEvent extends Equatable {
//   @override
//   List<Object> get props => [];
// }

// class VerifyOtpRequested extends VerificationEvent {
//   final String resetPasswordKey;
//   final String newPassword;
//   final String confirmNewPassword;

//   VerifyOtpRequested(
//       {required this.resetPasswordKey,
//       required this.newPassword,
//       required this.confirmNewPassword});

//   @override
//   List<Object> get props => [resetPasswordKey, newPassword, confirmNewPassword];
// }

// // States
// abstract class VerificationState extends Equatable {
//   @override
//   List<Object> get props => [];
// }

// class VerificationInitial extends VerificationState {}

// class VerificationLoading extends VerificationState {}

// class VerificationSuccess extends VerificationState {
//   final String message;

//   VerificationSuccess(this.message);

//   @override
//   List<Object> get props => [message];
// }

// class VerificationFailure extends VerificationState {
//   final String error;

//   VerificationFailure(this.error);

//   @override
//   List<Object> get props => [error];
// }

// // Bloc
// class VerificationBloc extends Bloc<VerificationEvent, VerificationState> {
//   final AuthRepository authRepository;

//   VerificationBloc({required this.authRepository})
//       : super(VerificationInitial()) {
//     on<VerifyOtpRequested>(_onVerifyOtpRequested);
//   }

//   Future<void> _onVerifyOtpRequested(
//       VerifyOtpRequested event, Emitter<VerificationState> emit) async {
//     emit(VerificationLoading());
//     try {
//       final message = await authRepository.verifyOtpAndResetPassword(
//           event.resetPasswordKey, event.newPassword, event.confirmNewPassword);
//       emit(VerificationSuccess(message));
//     } catch (e) {
//       emit(VerificationFailure(e.toString()));
//     }
//   }
// }

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:udemy_x_ho_growth/screens/forgotpassword/bloc/auth_repository.dart';

/// ---- EVENTS ---- ///
abstract class VerificationEvent extends Equatable {
  @override
  List<Object> get props => [];
}

class VerifyOtpRequested extends VerificationEvent {
  final String otp;
  final String newPassword;
  final String confirmNewPassword;

  VerifyOtpRequested(this.otp, this.newPassword, this.confirmNewPassword);

  @override
  List<Object> get props => [otp, newPassword, confirmNewPassword];
}

/// ---- STATES ---- ///
abstract class VerificationState extends Equatable {
  @override
  List<Object> get props => [];
}

class VerificationInitial extends VerificationState {}

class VerificationLoading extends VerificationState {}

class VerificationSuccess extends VerificationState {
  final String message;
  VerificationSuccess(this.message);

  @override
  List<Object> get props => [message];
}

class VerificationFailure extends VerificationState {
  final String error;
  VerificationFailure(this.error);

  @override
  List<Object> get props => [error];
}

/// ---- BLOC ---- ///
class VerificationBloc extends Bloc<VerificationEvent, VerificationState> {
  final AuthRepository authRepository;

  VerificationBloc(this.authRepository) : super(VerificationInitial()) {
    on<VerifyOtpRequested>((event, emit) async {
      emit(VerificationLoading());
      try {
        final message = await authRepository.verifyOtpAndResetPassword(
          event.otp,
          event.newPassword,
          event.confirmNewPassword,
        );
        emit(VerificationSuccess(message));
      } catch (e) {
        emit(VerificationFailure(e.toString()));
      }
    });
  }
}
