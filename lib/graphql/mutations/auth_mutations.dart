/// GraphQL mutation for user login
const String loginMutation = '''
  mutation Login(\$email: String!, \$password: String!) {
    login(email: \$email, password: \$password) {
      token
      userId
      email
      name
    }
  }
''';

/// GraphQL mutation for user registration
const String registerMutation = '''
  mutation Register(
    \$name: String!
    \$email: String!
    \$password: String!
    \$companyName: String!
    \$companyEmail: String!
    \$phone: String!
    \$address: String!
    \$state: String!
  ) {
    register(
      name: \$name
      email: \$email
      password: \$password
      companyName: \$companyName
      companyEmail: \$companyEmail
      phone: \$phone
      address: \$address
      state: \$state
    ) {
      token
      userId
      email
      name
      message
    }
  }
''';

/// GraphQL mutation for forgot password
const String forgotPasswordMutation = '''
  mutation ForgotPassword(\$email: String!) {
    forgotPassword(email: \$email) {
      success
      message
    }
  }
''';
