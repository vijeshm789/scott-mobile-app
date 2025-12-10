import 'package:get/get.dart';
import 'package:scott_mobile_app/config/bindings/add_address_binding.dart';
import 'package:scott_mobile_app/config/bindings/address_binding.dart';
import 'package:scott_mobile_app/config/bindings/cart_binding.dart';
import 'package:scott_mobile_app/config/bindings/checkout_binding.dart';
import 'package:scott_mobile_app/config/bindings/collection_binding.dart';
import 'package:scott_mobile_app/config/bindings/home_binding.dart';
import 'package:scott_mobile_app/config/bindings/landing_page_binding.dart';
import 'package:scott_mobile_app/config/bindings/login_binding.dart';
import 'package:scott_mobile_app/config/bindings/my_account_binding.dart';
import 'package:scott_mobile_app/config/bindings/order_confirmation_binding.dart';
import 'package:scott_mobile_app/config/bindings/order_detail_binding.dart';
import 'package:scott_mobile_app/config/bindings/order_history_binding.dart';
import 'package:scott_mobile_app/config/bindings/otp_verification_binding.dart';
import 'package:scott_mobile_app/config/bindings/product_detail_binding.dart';
import 'package:scott_mobile_app/config/bindings/profile_binding.dart';
import 'package:scott_mobile_app/config/bindings/proposal_confirmation_binding.dart';
import 'package:scott_mobile_app/config/bindings/proposal_detail_binding.dart';
import 'package:scott_mobile_app/config/bindings/proposal_history_binding.dart';
import 'package:scott_mobile_app/config/bindings/registration_binding.dart';
import 'package:scott_mobile_app/ui/screens/add_address_screen.dart';
import 'package:scott_mobile_app/ui/screens/adderss_screen.dart';
import 'package:scott_mobile_app/ui/screens/cart_screen.dart';
import 'package:scott_mobile_app/ui/screens/checkout_screen.dart';
import 'package:scott_mobile_app/ui/screens/collection_screen.dart';
import 'package:scott_mobile_app/ui/screens/home_screen.dart';
import 'package:scott_mobile_app/ui/screens/landing_page_screen.dart';
import 'package:scott_mobile_app/ui/screens/my_account_screen.dart';
import 'package:scott_mobile_app/ui/screens/my_profile_screen.dart';
import 'package:scott_mobile_app/ui/screens/order_confirmed_screen.dart';
import 'package:scott_mobile_app/ui/screens/order_detail_screen.dart';
import 'package:scott_mobile_app/ui/screens/order_history_screen.dart';
import 'package:scott_mobile_app/ui/screens/otp_verification_screen.dart';
import 'package:scott_mobile_app/ui/screens/product_detail_screen.dart';
import 'package:scott_mobile_app/ui/screens/proposal_confirmation_screen.dart';
import 'package:scott_mobile_app/ui/screens/proposal_detail_screen.dart';
import 'package:scott_mobile_app/ui/screens/proposal_history_screen.dart';
import '../ui/screens/login_screen.dart';
import '../ui/screens/registration_screen.dart';
import '../ui/screens/forgot_password_screen.dart';
import '../ui/screens/orders_screen.dart';
import '../ui/screens/customer_details_screen.dart';
import '../ui/screens/create_order_screen.dart';
import '../ui/screens/order_details_screen.dart';
import '../ui/screens/product_catalog_screen.dart';
import '../ui/screens/catalogue_screen.dart';

class AppRoutes {
  // Auth routes
  static const String login = '/login';
  static const String registration = '/registration';
  static const String otp = '/otp';
  static const String forgotPassword = '/forgot-password';

  // App routes
  static const String home = '/home';
  static const String cart = '/cart';
  static const String checkout = '/checkout';
  static const String landingPage = '/landingPage';
  static const String orders = '/orders';
  static const String addAddress = '/addAddress';
  static const String customerDetails = '/customer-details';
  static const String profile = '/profile';
  static const String collection = '/collection';
  static const String orderConfirmation = '/orderConfirmation';
  static const String createOrder = '/create-order';
  static const String orderDetails = '/orderDetail';
  static const String proposalDetails = '/proposalDetail';
  static const String proposalHistory = '/proposalHistory';
  static const String productCatalog = '/product-catalog';
  static const String productDetails = '/productDetail';
  static const String catalogue = '/catalogues';
  static const String myAccount = '/myAccount';
  static const String address = '/address';
  static const String orderHistory = '/orderHistory';
  static const String proposalConfirmation = '/proposalConfirmation';

  static List<GetPage> routes = [
    // Auth routes
    GetPage(name: login, page: () => LoginScreen(), binding: LoginBinding()),
    GetPage(
      name: registration,
      binding: RegistrationBinding(),
      page: () => RegistrationScreen(),
    ),
    GetPage(
      name: otp,
      binding: OtpVerificationBinding(),
      page: () => OtpVerificationScreen(),
    ),
    GetPage(
      name: myAccount,
      binding: MyAccountBinding(),
      page: () => MyAccountScreen(),
    ),
    GetPage(
      name: proposalConfirmation,
      binding: ProposalConfirmationBinding(),
      page: () => ProposalConfirmationScreen(),
    ),
    GetPage(
      name: profile,
      binding: ProfileBinding(),
      page: () => MyProfilScreen(),
    ),
    GetPage(
      name: address,
      binding: AddressBinding(),
      page: () => AddressScreen(),
    ),
    GetPage(
      name: orderDetails,
      binding: OrderDetailBinding(),
      page: () => OrderDetailScreen(),
    ),
    GetPage(
      name: orderHistory,
      binding: OrderHistoryBinding(),
      page: () => OrderHistoryScreen(),
    ),
    GetPage(
      name: proposalDetails,
      binding: ProposalDetailBinding(),
      page: () => ProposalDetailScreen(),
    ),
    GetPage(
      name: proposalHistory,
      binding: ProposalHistoryBinding(),
      page: () => ProposalHistoryScreen(),
    ),
    GetPage(
      transition: Transition.noTransition,
      name: '/checkoutSummary',
      binding: CheckoutBinding(),
      page: () => CheckoutScreen(),
    ),
    GetPage(
      name: collection,
      binding: CollectionBinding(),
      page: () => CollectionScreen(),
    ),
    GetPage(name: cart, binding: CartBinding(), page: () => CartScreen()),
    GetPage(
      name: addAddress,
      binding: AddAddressBinding(),
      page: () => AddAddressScreen(),
    ),
    GetPage(
      name: productDetails,
      binding: ProductDetailBinding(),
      page: () => ProductDetailScreen(),
    ),
    GetPage(
      name: checkout,
      binding: CheckoutBinding(),
      page: () => CheckoutScreen(),
    ),
    GetPage(
      name: orderConfirmation,
      binding: OrderConfirmationBinding(),
      page: () => OrderConfirmedScreen(),
    ),
    GetPage(name: forgotPassword, page: () => const ForgotPasswordScreen()),
    // App routes
    GetPage(name: home, page: () => HomeScreen(), binding: HomeBinding()),
    GetPage(
      name: landingPage,
      page: () => LandingPageScreen(),
      binding: LandingPageBinding(),
    ),
    GetPage(name: orders, page: () => const OrdersScreen()),
    GetPage(name: customerDetails, page: () => const CustomerDetailsScreen()),
    // GetPage(name: profile, page: () => const ProfileScreen()),
    GetPage(name: createOrder, page: () => const CreateOrderScreen()),
    GetPage(name: orderDetails, page: () => const OrderDetailsScreen()),
    GetPage(name: productCatalog, page: () => const ProductCatalogScreen()),
    GetPage(name: catalogue, page: () => const CatalogueScreen()),
  ];
}
