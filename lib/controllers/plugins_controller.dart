// ignore_for_file: invalid_use_of_protected_member, unnecessary_null_comparison, prefer_is_empty, unnecessary_overrides

import 'package:get/get.dart';
import 'package:scott_mobile_app/controllers/base_controller.dart';
import 'package:scott_graphql_package/src/services/plugin_service.dart';
import 'package:scott_mobile_app/models/plugins_model.dart';

class PluginsController extends GetxController with BaseController {
  PluginService? pluginService;
  var plugins = [].obs;
  var isWhatsapp = false.obs;
  var isLoyality = false.obs;

  // Analytics IDs - Reactive properties
  var googleAnalyticsId = Rxn<String>();
  var facebookPixelId = Rxn<String>();
  var microsoftClarityId = Rxn<String>();

  @override
  void onInit() {
    pluginService = PluginService();
    getPlugins();
    super.onInit();
  }

  Future getPlugins() async {
    var apiResult = await pluginService!.getPlugins();
    var result = apiResult.data;
    if (result != null) {
      var response = pluginsVMFromJson(result);
      plugins.value = response;
    }
  }

  getPluginValue(type) {
    if (plugins.value != null && plugins.value.length > 0) {
      var pluginData = plugins.value.firstWhereOrNull(
        (element) => element.name == type,
      );
      if (pluginData != null) {
        return pluginData;
      } else {
        return null;
      }
    } else {
      return null;
    }
  }

  @override
  void onClose() {
    super.onClose();
  }
}
