// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:graphql_flutter/graphql_flutter.dart';
// import 'package:udemy_x_ho_growth/Sign-up/bloc/graphql_client.dart';
// import 'auth_event.dart';
// import 'auth_state.dart';

// class AuthBloc extends Bloc<AuthEvent, AuthState> {
//   AuthBloc() : super(AuthInitial()) {
//     on<SignUpEvent>(_signUp);
//   }

//   Future<void> _signUp(SignUpEvent event, Emitter<AuthState> emit) async {
//     emit(AuthLoading());

//     const String signUpMutation = """
//       mutation Register(\$input: StudentRegisterInput!) {
//         newStudentRegister(studentRegisterInput: \$input) {
//           access_token
//           message
//           is_success
//           user {
//             id
//             fullName
//             email
//           }
//         }
//       }
//     """;

//     final variables = {
//       "input": {
//         "name": event.name,
//         "email": event.email,
//         "mobileNo": event.mobileNo,
//         "password": event.password,
//         "confirmPassword": event.confirmPassword,
//       }
//     };

//     try {
//       final result =
//           await GraphQLService().mutate(signUpMutation, variables: variables);

//       if (result.hasException) {
//         emit(AuthFailure(error: result.exception.toString()));
//       } else {
//         final data = result.data?['newStudentRegister'];
//         if (data != null && data['is_success'] == true) {
//           emit(AuthSuccess(message: data['message']));
//         } else {
//           emit(AuthFailure(error: data?['message'] ?? "Signup failed"));
//         }
//       }
//     } catch (e) {
//       emit(AuthFailure(error: e.toString()));
//     }
//   }
// }

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:graphql_flutter/graphql_flutter.dart';
import 'package:connectivity_plus/connectivity_plus.dart'; // Add this
import 'package:udemy_x_ho_growth/Sign-up/bloc/graphql_client.dart';
import 'auth_event.dart';
import 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  AuthBloc() : super(AuthInitial()) {
    on<SignUpEvent>(_signUp);
  }

  Future<void> _signUp(SignUpEvent event, Emitter<AuthState> emit) async {
    emit(AuthLoading());

    // Check internet connection
    var connectivityResult = await Connectivity().checkConnectivity();
    if (connectivityResult == ConnectivityResult.none) {
      emit(AuthFailure(error: "No Internet Connection"));
      return;
    }

    const String signUpMutation = """
      mutation Register(\$input: StudentRegisterInput!) {
        newStudentRegister(studentRegisterInput: \$input) {
          access_token
          message
          is_success
          user {
            id
            fullName
            email
          }
        }
      }
    """;

    final variables = {
      "input": {
        "name": event.name,
        "email": event.email,
        "mobileNo": event.mobileNo,
        "password": event.password,
        "confirmPassword": event.confirmPassword,
      }
    };

    try {
      final result =
          await GraphQLService().mutate(signUpMutation, variables: variables);

      if (result.hasException) {
        emit(AuthFailure(error: result.exception.toString()));
      } else {
        final data = result.data?['newStudentRegister'];
        if (data != null && data['is_success'] == true) {
          emit(AuthSuccess(message: data['message']));
        } else {
          emit(AuthFailure(error: data?['message'] ?? "Signup failed"));
        }
      }
    } catch (e) {
      emit(AuthFailure(error: "Something went wrong. Please try again."));
    }
  }
}
