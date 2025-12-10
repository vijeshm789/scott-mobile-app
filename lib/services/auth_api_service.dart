import 'package:scott_graphql_package/scott_graphql_package.dart';
import '../models/auth/login_response.dart';
import '../models/auth/registration_response.dart';
import '../models/auth/forgot_password_response.dart';
import '../graphql/mutations/auth_mutations.dart';

/// Authentication API service
class AuthApiService extends BaseApiService {
  /// Login user with email and password
  Future<ApiResponse<LoginResponse>> login({
    required String email,
    required String password,
    required String operationName,
  }) async {
    return executeMutation<LoginResponse>(
      mutation: loginMutation,
      operationName: operationName,
      variables: {'email': email, 'password': password},
      parser: (data) {
        return LoginResponse.fromJson(data['login']);
      },
    );
  }

  /// Register a new user
  Future<ApiResponse<RegistrationResponse>> register({
    required String name,
    required String email,
    required String password,
    required String companyName,
    required String companyEmail,
    required String phone,
    required String address,
    required String state,
  }) async {
    return executeMutation<RegistrationResponse>(
      mutation: registerMutation,
      operationName: "operationName",
      variables: {
        'name': name,
        'email': email,
        'password': password,
        'companyName': companyName,
        'companyEmail': companyEmail,
        'phone': phone,
        'address': address,
        'state': state,
      },
      parser: (data) {
        return RegistrationResponse.fromJson(data['register']);
      },
    );
  }

  /// Request password reset OTP
  Future<ApiResponse<ForgotPasswordResponse>> forgotPassword({
    required String email,
    required String operationName,
  }) async {
    return executeMutation<ForgotPasswordResponse>(
      mutation: forgotPasswordMutation,
      operationName: operationName,
      variables: {'email': email},
      parser: (data) {
        return ForgotPasswordResponse.fromJson(data['forgotPassword']);
      },
    );
  }
}
