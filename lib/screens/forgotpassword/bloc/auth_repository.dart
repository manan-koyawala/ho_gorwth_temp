// import 'package:graphql_flutter/graphql_flutter.dart';

// class AuthRepository {
//   final GraphQLClient client;

//   AuthRepository({required this.client});

//   Future<String> requestPasswordReset(String email) async {
//     const String mutation = """
//       mutation ForgotPassword(\$email: String!) {
//         resetPasswordToken(forgotPasswordInput: { email: \$email, type: APP })
//       }
//     """;

//     final MutationOptions options = MutationOptions(
//       document: gql(mutation),
//       variables: {'email': email},
//     );

//     final QueryResult result = await client.mutate(options);

//     if (result.hasException) {
//       final errors = result.exception?.graphqlErrors;
//       if (errors != null && errors.isNotEmpty) {
//         return errors.first.message; // Return API error message
//       }
//       return "Something went wrong. Please try again.";
//     }

//     return "A password reset link has been sent.";
//   }
// }

// import 'package:graphql_flutter/graphql_flutter.dart';

// class AuthRepository {
//   final GraphQLClient client;

//   AuthRepository({required this.client});

//   static const String resetPasswordMutation = """
//     mutation ResetPassword(\$input: ForgotPasswordInput!) {
//       resetPasswordToken(forgotPasswordInput: \$input)
//     }
//   """;

//   Future<String> requestPasswordReset(String email) async {
//     final MutationOptions options = MutationOptions(
//       document: gql(resetPasswordMutation),
//       variables: {
//         "input": {
//           "email": email,
//           "type": "APP",
//         },
//       },
//     );

//     final QueryResult result = await client.mutate(options);

//     if (result.hasException) {
//       final errorMessage = result.exception!.graphqlErrors.isNotEmpty
//           ? result.exception!.graphqlErrors.first.message
//           : "Something went wrong. Please try again.";

//       throw Exception(errorMessage);
//     } else {
//       return "Reset password link sent!";
//     }
//   }
// }

// import 'package:graphql_flutter/graphql_flutter.dart';

// class AuthRepository {
//   final GraphQLClient client;

//   AuthRepository({required this.client});

//   // Mutation for requesting a password reset (sending the reset link/OTP)
//   static const String resetPasswordMutation = """
//     mutation ResetPassword(\$input: ForgotPasswordInput!) {
//       resetPasswordToken(forgotPasswordInput: \$input)
//     }
//   """;

//   Future<String> requestPasswordReset(String email) async {
//     final MutationOptions options = MutationOptions(
//       document: gql(resetPasswordMutation),
//       variables: {
//         "input": {
//           "email": email,
//           "type": "APP", // Assuming "type" is defined in ForgotPasswordInput.
//         },
//       },
//     );

//     final QueryResult result = await client.mutate(options);

//     if (result.hasException) {
//       throw Exception(result.exception.toString());
//     } else {
//       return "Reset password link sent!";
//     }
//   }

//   // Mutation for verifying OTP and resetting the password.
//   // Updated to use variables rather than hardcoded values.
//   static const String verifyOtpAndResetPasswordMutation = """
//     mutation VerifyResetPassword(\$input: ResetForgotPasswordInput!) {
//       resetForgotPassword(resetForgotPasswordInput: \$input)
//     }
//   """;

//   Future<String> verifyOtpAndResetPassword(String resetPasswordKey,
//       String newPassword, String confirmNewPassword) async {
//     final MutationOptions options = MutationOptions(
//       document: gql(verifyOtpAndResetPasswordMutation),
//       variables: {
//         "input": {
//           "resetPasswordKey": resetPasswordKey,
//           "newPassword": newPassword,
//           "confirmNewPassword": confirmNewPassword,
//         },
//       },
//     );

//     final QueryResult result = await client.mutate(options);

//     if (result.hasException) {
//       throw Exception(result.exception.toString());
//     } else {
//       return result.data?['resetForgotPassword'] ??
//           "Successfully verified password!";
//     }
//   }
// }

//working
// import 'package:graphql_flutter/graphql_flutter.dart';

// class AuthRepository {
//   final GraphQLClient client;

//   AuthRepository({required this.client});

//   /// ---- GraphQL Mutations ---- ///

//   // Mutation for requesting a password reset (sending the reset link/OTP)
//   static const String resetPasswordMutation = """
//     mutation ResetPassword(\$input: ForgotPasswordInput!) {
//       resetPasswordToken(forgotPasswordInput: \$input)
//     }
//   """;

//   // Mutation for verifying OTP and resetting the password.
//   static const String verifyOtpAndResetPasswordMutation = """
//     mutation VerifyResetPassword(\$input: ResetForgotPasswordInput!) {
//       resetForgotPassword(resetForgotPasswordInput: \$input)
//     }
//   """;

//   /// ---- API Calls ---- ///

//   /// Request Password Reset
//   Future<String> requestPasswordReset(String email) async {
//     try {
//       final MutationOptions options = MutationOptions(
//         document: gql(resetPasswordMutation),
//         variables: {
//           "input": {
//             "email": email,
//             "type": "APP", // Assuming "type" is required in the input.
//           },
//         },
//       );

//       final QueryResult result = await client.mutate(options);

//       if (result.hasException) {
//         throw Exception(_extractGraphQLError(result));
//       }
//       return "Reset password link sent successfully!";
//     } catch (e) {
//       return Future.error(e.toString());
//     }
//   }

//   /// Verify OTP and Reset Password
//   Future<String> verifyOtpAndResetPassword(String resetPasswordKey,
//       String newPassword, String confirmNewPassword) async {
//     try {
//       final MutationOptions options = MutationOptions(
//         document: gql(verifyOtpAndResetPasswordMutation),
//         variables: {
//           "input": {
//             "resetPasswordKey": resetPasswordKey,
//             "newPassword": newPassword,
//             "confirmNewPassword": confirmNewPassword,
//           },
//         },
//       );

//       final QueryResult result = await client.mutate(options);

//       if (result.hasException) {
//         throw Exception(_extractGraphQLError(result));
//       }

//       return result.data?['resetForgotPassword'] ??
//           "Password reset successful!";
//     } catch (e) {
//       return Future.error(e.toString());
//     }
//   }

//   /// ---- Helper Function ---- ///
//   /// Extracts GraphQL error messages for better debugging
//   String _extractGraphQLError(QueryResult result) {
//     if (result.exception != null &&
//         result.exception!.graphqlErrors.isNotEmpty) {
//       return result.exception!.graphqlErrors.first.message;
//     }
//     return "An unknown error occurred. Please try again.";
//   }
// }

import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:graphql_flutter/graphql_flutter.dart';

class AuthRepository {
  final GraphQLClient client;
  final FlutterSecureStorage secureStorage = const FlutterSecureStorage();

  AuthRepository({required this.client});

  /// ---- GraphQL Mutations ---- ///

  // Mutation for requesting a password reset (sending the reset link/OTP)
  static const String resetPasswordMutation = """
    mutation ResetPassword(\$input: ForgotPasswordInput!) {
      resetPasswordToken(forgotPasswordInput: \$input)
    }
  """;

  // Mutation for verifying OTP and resetting the password.
  static const String verifyOtpAndResetPasswordMutation = """
    mutation VerifyResetPassword(\$input: ResetForgotPasswordInput!) {
      resetForgotPassword(resetForgotPasswordInput: \$input)
    }
  """;

  /// ---- API Calls ---- ///

  /// Request Password Reset
  Future<String> requestPasswordReset(String email) async {
    try {
      final MutationOptions options = MutationOptions(
        document: gql(resetPasswordMutation),
        variables: {
          "input": {
            "email": email,
            "type": "APP", // Assuming "type" is required in the input.
          },
        },
      );

      final QueryResult result = await client.mutate(options);

      if (result.hasException) {
        throw Exception(_extractGraphQLError(result));
      }

      // 🔹 Save the email temporarily for the reset process
      await secureStorage.write(key: "reset_email", value: email);

      return "Reset password link sent successfully!";
    } catch (e) {
      return Future.error(e.toString());
    }
  }

  /// Verify OTP and Reset Password
  Future<String> verifyOtpAndResetPassword(String resetPasswordKey,
      String newPassword, String confirmNewPassword) async {
    try {
      final MutationOptions options = MutationOptions(
        document: gql(verifyOtpAndResetPasswordMutation),
        variables: {
          "input": {
            "resetPasswordKey": resetPasswordKey,
            "newPassword": newPassword,
            "confirmNewPassword": confirmNewPassword,
          },
        },
      );

      final QueryResult result = await client.mutate(options);

      if (result.hasException) {
        throw Exception(_extractGraphQLError(result));
      }

      final successMessage =
          result.data?['resetForgotPassword'] ?? "Password reset successful!";

      // 🔹 Retrieve stored email for login
      String? email = await secureStorage.read(key: "reset_email");

      if (email != null) {
        // 🔹 Auto-login the user with the new password
        await _autoLogin(email, newPassword);
      }

      return successMessage;
    } catch (e) {
      return Future.error(e.toString());
    }
  }

  /// ---- Auto Login after Password Reset ---- ///
  Future<void> _autoLogin(String email, String password) async {
    const String loginMutation = """
      mutation Login(\$email: String!, \$password: String!) {
        login(email: \$email, password: \$password) {
          user {
            id
            name
            email
          }
        }
      }
    """;

    final MutationOptions options = MutationOptions(
      document: gql(loginMutation),
      variables: {
        "email": email,
        "password": password,
      },
    );

    final QueryResult result = await client.mutate(options);

    if (result.hasException) {
      throw Exception("Login failed: ${_extractGraphQLError(result)}");
    }

    final Map<String, dynamic>? user = result.data?['login']['user'];

    if (user != null) {
      // 🔹 Save User Info Securely (without token)
      await secureStorage.write(key: "user_id", value: user['id']);
      await secureStorage.write(key: "user_name", value: user['name']);
      await secureStorage.write(key: "user_email", value: user['email']);
    }
  }

  /// ---- Helper Function ---- ///
  /// Extracts GraphQL error messages for better debugging
  String _extractGraphQLError(QueryResult result) {
    if (result.exception != null &&
        result.exception!.graphqlErrors.isNotEmpty) {
      return result.exception!.graphqlErrors.first.message;
    }
    return "An unknown error occurred. Please try again.";
  }

  signUp(
      {required String name,
      required String email,
      required String mobileNo,
      required String password,
      required String confirmPassword}) {}
}
