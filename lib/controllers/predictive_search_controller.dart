// ignore_for_file: unused_local_variable, unnecessary_null_comparison, invalid_use_of_protected_member, prefer_typing_uninitialized_variables, avoid_function_literals_in_foreach_calls

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:scott_mobile_app/controllers/base_controller.dart';
import 'package:scott_mobile_app/controllers/theme_controller.dart';
import 'package:scott_mobile_app/models/landing_page_model.dart';
import 'package:scott_mobile_app/models/search_model.dart';
import 'package:scott_mobile_app/services/keyboard.dart';
import 'package:scott_mobile_app/ui/widgets/common_widgets/speech_to_text.dart';
import 'package:scott_graphql_package/src/services/collection_service.dart';
import 'package:scott_mobile_app/ui/widgets/common_widgets/wishlist_popup.dart';

class PredictiveSearchController extends GetxController with BaseController {
  CollectionService? collectionRepo;
  var suggestions = [].obs;
  var searchQuery = [].obs;
  var searchSetting = SearchSettingVM(
    sId: null,
    popularSearches: [],
    recommendedProducts: null,
  ).obs;
  var isLoading = false.obs;
  var isNoData = false.obs;
  var collectionProduct = [].obs;
  var template = {}.obs;
  var isTemplateLoading = false.obs;
  var wishlistFlag = false.obs;
  final themeController = Get.find<ThemeController>();
  var nectarReviews = [];

  @override
  void onInit() {
    collectionRepo = CollectionService();
    getTemplate();
    super.onInit();
  }

  getTemplate() async {
    isTemplateLoading.value = true;
    List<dynamic> allTemplates = themeController.allTemplate.value;
    template.value = allTemplates.firstWhereOrNull(
      (value) => value['id'] == 'search',
    );
    isTemplateLoading.value = false;
  }

  Future openVoiceSearch(context, pageType) async {
    KeyboardUtil.hideKeyboard(context);
    var permission = await Permission.microphone.status;
    if (permission.isDenied || permission.isPermanentlyDenied) {
      permission = await Permission.microphone.request();
      if (permission.isDenied) {
        return;
      }
    }

    if (permission.isPermanentlyDenied) {
      openAppSettings();
      return;
    }

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return SpeechToTextPopup();
      },
    ).then((value) {
      if (value != null) {
        var recentSearch = GetStorage().read("recentSearch") ?? [];
        if (!recentSearch.contains(value.trim())) {
          searchQuery.value.add(value.trim());
          GetStorage().write("recentSearch", searchQuery.value);
        }
        checkTypeAndNavigate(context, pageType, value.trim());
      }
    });
  }

  Future checkTypeAndNavigate(context, type, searchInput) async {
    if (type == 'searchPage') {
      await Get.toNamed(
        '/searchPage',
        preventDuplicates: false,
        arguments: {"search": searchInput},
      );
    } else {
      var results = await Get.toNamed(
        '/searchPage',
        preventDuplicates: false,
        arguments: {"search": searchInput},
      );
    }
  }

  Future submitSearch(context, value, pageName) async {
    RegExp regex = RegExp(r'^.{1,100}$');
    if (value.trim().isNotEmpty) {
      if (regex.hasMatch(value)) {
        var recentSearch = GetStorage().read("recentSearch") ?? [];

        if (!recentSearch.contains(value.trim())) {
          searchQuery.value.add(value.trim());
          GetStorage().write("recentSearch", searchQuery.value);
        }

        suggestions.value = [];
        Navigator.of(context).pop();

        if (pageName == 'searchPage') {
          await Get.toNamed(
            '/searchPage',
            preventDuplicates: false,
            arguments: {"search": value.trim()},
          );
        } else {
          onSearchProduct(value.trim());
        }
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Please enter a valid search query.'),
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Please enter a non-empty search query.'),
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  // Future submitSearch(context, value, pageName) async {
  //   RegExp regex = RegExp(r'^.{1,50}$');
  //   if (value.trim().isNotEmpty) {
  //     if (regex.hasMatch(value)) {
  //       var recentSearch = GetStorage().read("recentSearch");
  //       if (recentSearch != null && recentSearch.length > 0)
  //         searchQuery.value.add(value);
  //       else
  //         searchQuery.value.add(value);
  //       GetStorage().write("recentSearch", searchQuery.value);
  //       suggestions.value = [];
  //       Navigator.of(context).pop();
  //       if (pageName == 'searchPage') {
  //         Navigator.pushReplacementNamed(context, '/searchPage',
  //             arguments: {"search": value.trim()});
  //       } else {
  //         onSearchProduct(value.trim());
  //       }
  //     } else {
  //       ScaffoldMessenger.of(context).showSnackBar(
  //         SnackBar(
  //           content: Text('Please enter a valid search query.'),
  //           behavior: SnackBarBehavior.floating,
  //         ),
  //       );
  //     }
  //   } else {
  //     ScaffoldMessenger.of(context).showSnackBar(
  //       SnackBar(
  //         content: Text('Please enter a non-empty search query.'),
  //         behavior: SnackBarBehavior.floating,
  //       ),
  //     );
  //   }
  // }

  onSearchProduct(value) async {
    var results = await Get.toNamed(
      '/searchPage',
      preventDuplicates: false,
      arguments: {"search": value},
    );
  }

  Future navigateToProductDetails(product) async {
    var result = await Get.toNamed('/productDetail', arguments: product);
  }

  Future openWishlistPopup(productId, product) async {
    var userId = GetStorage().read('utoken');
    if (userId != null) {
      var result = await Get.bottomSheet(
        SizedBox(
          height: MediaQuery.of(Get.context!).size.height / 0.1,
          child: WishlistPopup(product: product, productId: product.sId),
        ),
        enterBottomSheetDuration: Duration(milliseconds: 200),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(20),
            topRight: Radius.circular(20),
          ),
        ),
      );
      if (result != null) {
        changeWishlist(result['wishlistCollection'], productId);
      }
    } else {
      var result = await Get.toNamed('/login', arguments: {"path": "/home"});
      if (result != null) {
        userId = result;
      }
    }
  }

  changeWishlist(wishlistCollections, productId) {
    if (collectionProduct.value != null && collectionProduct.value.isNotEmpty) {
      var element;
      var product;
      for (var i = 0; i < collectionProduct.value.length; i++) {
        element = collectionProduct.value[i];
        if (element['products'] != null && element['products'].isNotEmpty) {
          for (var j = 0; j < element['products'].length; j++) {
            product = element['products'][j];
            if (product.sId == productId) {
              collectionProduct.value[i]['products'][j].wishlistCollection =
                  wishlistCollections;
              collectionProduct.value[i]['products'][j].isWishlist =
                  (wishlistCollections != null &&
                  wishlistCollections.isNotEmpty);
            }
          }
        }
      }
      wishlistFlag.value = !wishlistFlag.value;
    }
  }

  List<ProductSizeOptions> getAvailableOptions(PromotionProductsVM product) {
    List<ProductSizeOptions> sizeOptions = [];

    var options = product.options;
    if (options != null && options.isNotEmpty) {
      PromotionProductOptionsVM size = options.firstWhere(
        (element) => element.name == "Size",
        orElse: () => PromotionProductOptionsVM(
          name: null,
          sId: null,
          values: [],
          sTypename: null,
        ),
      );
      if (size != null && size.values != null && size.values.isNotEmpty) {
        product.variants!.forEach((e) {
          var variantOptions = e.title!.split(' / ');
          size.values.forEach((da) {
            var haveSizeOption = variantOptions.contains(da.name);
            bool containSize = sizeOptions.any((obj) => obj.name == da.name);
            if (haveSizeOption && !containSize) {
              var sizeList = ProductSizeOptions(
                name: da.name,
                isAvailable: e.availableForSale,
              );
              sizeOptions.add(sizeList);
            }
          });
        });
        return sizeOptions;
      } else {
        return sizeOptions;
      }
    } else {
      return sizeOptions;
    }
  }

  @override
  void dispose() {
    suggestions.clear();
    super.dispose();
  }
}
