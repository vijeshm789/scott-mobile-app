OrderSettingVM orderSettingVMFromJson(dynamic str) =>
    (OrderSettingVM.fromJson(str));

class OrderSettingVM {
  late final String? orderType;
  late final List<String>? userType;
  late final bool? isProposal;
  OrderSettingVM({
    required this.orderType,
    required this.userType,
    required this.isProposal,
  });

  OrderSettingVM.fromJson(dynamic json) {
    print('json data ${json.userType}');
    orderType = json.orderType;
    userType = json.userType;
    isProposal = json.isProposal;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['orderType'] = this.orderType;
    data['userType'] = this.userType;
    data['isProposal'] = this.isProposal;
    return data;
  }
}
