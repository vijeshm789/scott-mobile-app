class Product {
  final String id;
  final String name;
  final String designNo;
  final double price;
  final int totalStock;
  final String color;
  final String? category;
  final double brandingCost;
  final List<String> images;
  final List<SizeStock> sizeStocks;
  final String? description;
  final double? mrp;

  Product({
    required this.id,
    required this.name,
    required this.designNo,
    required this.price,
    required this.totalStock,
    required this.color,
    this.category,
    this.brandingCost = 0.0,
    this.images = const [],
    this.sizeStocks = const [],
    this.description,
    this.mrp,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      designNo: json['designNo'] ?? '',
      price: (json['price'] ?? 0).toDouble(),
      totalStock: json['totalStock'] ?? 0,
      color: json['color'] ?? '',
      category: json['category'],
      brandingCost: (json['brandingCost'] ?? 0).toDouble(),
      images: (json['images'] as List<dynamic>?)?.cast<String>() ?? [],
      sizeStocks: (json['sizeStocks'] as List<dynamic>?)
              ?.map((s) => SizeStock.fromJson(s))
              .toList() ??
          [],
      description: json['description'],
      mrp: json['mrp']?.toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'designNo': designNo,
      'price': price,
      'totalStock': totalStock,
      'color': color,
      'category': category,
      'brandingCost': brandingCost,
      'images': images,
      'sizeStocks': sizeStocks.map((s) => s.toJson()).toList(),
      'description': description,
      'mrp': mrp,
    };
  }
}

class SizeStock {
  final String size;
  final int oneDayStock;
  final int threeDayStock;
  final int totalStock;

  SizeStock({
    required this.size,
    required this.oneDayStock,
    required this.threeDayStock,
    required this.totalStock,
  });

  factory SizeStock.fromJson(Map<String, dynamic> json) {
    return SizeStock(
      size: json['size'] ?? '',
      oneDayStock: json['oneDayStock'] ?? 0,
      threeDayStock: json['threeDayStock'] ?? 0,
      totalStock: json['totalStock'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'size': size,
      'oneDayStock': oneDayStock,
      'threeDayStock': threeDayStock,
      'totalStock': totalStock,
    };
  }
}
