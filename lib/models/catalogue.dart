class Catalogue {
  final String? id;
  final String companyName;
  final String? description;
  final MarginType marginType;
  final double marginValue;
  final bool displayStock;
  final bool displayBankDetails;
  final String? fullName;
  final List<String> categories;

  Catalogue({
    this.id,
    required this.companyName,
    this.description,
    this.marginType = MarginType.value,
    this.marginValue = 0.0,
    this.displayStock = true,
    this.displayBankDetails = false,
    this.fullName,
    this.categories = const [],
  });

  factory Catalogue.fromJson(Map<String, dynamic> json) {
    return Catalogue(
      id: json['id'],
      companyName: json['companyName'] ?? '',
      description: json['description'],
      marginType: MarginType.values.firstWhere(
        (m) => m.toString() == 'MarginType.${json['marginType']}',
        orElse: () => MarginType.value,
      ),
      marginValue: (json['marginValue'] ?? 0).toDouble(),
      displayStock: json['displayStock'] ?? true,
      displayBankDetails: json['displayBankDetails'] ?? false,
      fullName: json['fullName'],
      categories: (json['categories'] as List<dynamic>?)?.cast<String>() ?? [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'companyName': companyName,
      'description': description,
      'marginType': marginType.toString().split('.').last,
      'marginValue': marginValue,
      'displayStock': displayStock,
      'displayBankDetails': displayBankDetails,
      'fullName': fullName,
      'categories': categories,
    };
  }
}

enum MarginType {
  percentage,
  value,
}
