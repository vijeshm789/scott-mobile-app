// ignore_for_file: unused_local_variable

import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:scott_mobile_app/controllers/shop_controller.dart';
import 'package:scott_mobile_app/controllers/site_setting_controller.dart';
import 'package:scott_mobile_app/ui/widgets/common_widgets/loading_icon.dart';
import 'firebase_options.dart';
import 'package:scott_graphql_package/scott_graphql_package.dart';
import 'package:scott_mobile_app/config/config.dart';
import 'package:scott_mobile_app/utils/size_config.dart';
import 'config/routes.dart';
import 'config/bindings.dart';
import 'utils/constants.dart';
import 'controllers/auth_controller.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Firebase
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  await GetStorage.init();

  // Initialize GraphQL client
  final graphQLConfig = GraphQLConfig(
    endpoint: graphqlEndpoint,
    headers: {
      'Content-Type': 'application/json',
      'country': "India",
      "origin": origin,
    },
    defaultTimeout: const Duration(seconds: 30),
  );

  GraphQLClientManager.instance.initialize(graphQLConfig);

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Initialize AuthController
    final authController = Get.put(AuthController());
    final siteSettingController = Get.put(SiteSettingController());
    final siteSettingData = siteSettingController.getSiteSetting();
    final _controller = Get.put(ShopController());
    SizeConfig().init(context);

    return Obx(() {
      // Show loading indicator while checking auth status
      if (authController.isLoading.value) {
        return const MaterialApp(
          debugShowCheckedModeBanner: false,
          home: Scaffold(body: Center(child: LoadingIcon())),
        );
      }

      return GetMaterialApp(
        title: AppStrings.appName,
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          primaryColor: AppColors.primary,
          scaffoldBackgroundColor: AppColors.background,
          colorScheme: ColorScheme.fromSeed(
            seedColor: AppColors.primary,
            primary: AppColors.primary,
            secondary: AppColors.secondary,
          ),
          appBarTheme: const AppBarTheme(
            backgroundColor: Colors.white,
            foregroundColor: AppColors.textPrimary,
            elevation: 0,
            centerTitle: false,
          ),
          floatingActionButtonTheme: const FloatingActionButtonThemeData(
            backgroundColor: AppColors.primary,
            foregroundColor: Colors.white,
          ),
          cardTheme: CardThemeData(
            elevation: AppDimensions.elevation,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(AppDimensions.borderRadius),
            ),
          ),
          inputDecorationTheme: InputDecorationTheme(
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppDimensions.borderRadius),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppDimensions.borderRadius),
              borderSide: const BorderSide(color: AppColors.primary, width: 2),
            ),
          ),
          textTheme: const TextTheme(
            headlineLarge: AppTextStyles.heading1,
            headlineMedium: AppTextStyles.heading2,
            headlineSmall: AppTextStyles.heading3,
            bodyLarge: AppTextStyles.body1,
            bodyMedium: AppTextStyles.body2,
            bodySmall: AppTextStyles.caption,
          ),
        ),
        // Initialize global bindings
        initialBinding: GlobalBindings(),
        // Setup routes - determined by auth status
        initialRoute: authController.getInitialRoute(),
        getPages: AppRoutes.routes,
        // Default transition
        defaultTransition: Transition.cupertino,
      );
    });
  }
}
