// ignore_for_file: prefer_collection_literals

import 'package:scott_mobile_app/utils/constants.dart';

CartVMMOdel cartFromJson(dynamic str) => (CartVMMOdel.fromJson(str.toJson()));

class CartVMMOdel {
  late final CartProductPriceSummary? orderSummary;
  late final List<Cart> products;
  late final List<CartRelatedProductVM> relatedProducts;

  CartVMMOdel({
    required this.products,
    required this.orderSummary,
    required this.relatedProducts,
  });

  CartVMMOdel.fromJson(Map<String, dynamic> json) {
    // print("json data--->>1 ${json}");
    orderSummary = json['orderSummary'] != null
        ? CartProductPriceSummary.fromJson(json['orderSummary'])
        : null;
    if (json['product'] != null) {
      products = <Cart>[];
      json['product'].forEach((v) {
        products.add(Cart.fromJson(v));
      });
    }
    if (json['relatedProducts'] != null) {
      relatedProducts = <CartRelatedProductVM>[];
      json['relatedProducts'].forEach((v) {
        relatedProducts.add(CartRelatedProductVM.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    if (orderSummary != null) {
      data['orderSummary'] = orderSummary!.toJson();
    }
    data['product'] = products.map((v) => v.toJson()).toList();
    data['relatedProducts'] = relatedProducts.map((v) => v.toJson()).toList();
    return data;
  }
}

class CartRelatedProductVM {
  late final String? sId;
  late final String? productId;
  late final String? name;
  late final String? description;
  late final String? type;
  late final String? url;
  late final int? moq;
  late final bool? isOutofstock;
  late final bool? isMultiple;
  late final bool? showPrice;
  late final bool? showPriceRange;
  late final String? imageId;
  late final String? priceType;
  late final RelatedProductRibbonVM? ribbon;
  late final RelatedProductPriceVM? price;
  late final bool? isWishlist;
  late final List? wishlistCollection;
  late final bool? showWishlist;
  late final RelatedProductImageVM? images;
  late final String? sTypename;

  CartRelatedProductVM({
    required this.sId,
    required this.productId,
    required this.name,
    required this.description,
    required this.type,
    required this.url,
    required this.moq,
    required this.isOutofstock,
    required this.isMultiple,
    required this.showPrice,
    required this.showPriceRange,
    required this.imageId,
    required this.priceType,
    required this.ribbon,
    required this.price,
    required this.images,
    required this.sTypename,
    required this.isWishlist,
    required this.wishlistCollection,
    required this.showWishlist,
  });

  CartRelatedProductVM.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    productId = json['productId'];
    name = json['name'];
    description = json['description'];
    isWishlist = json['isWishlist'];
    wishlistCollection = json['wishlistCollection'];
    type = json['type'];
    url = json['url'];
    moq = json['moq'];
    isOutofstock = json['isOutofstock'] == true ? true : false;
    isMultiple = json['isMultiple'];
    showPrice = json["showPrice"];
    showPriceRange = json["showPriceRange"];
    imageId = json['imageId'];
    priceType = json['priceType'];
    showWishlist = json['showWishlist'];
    price = json['price'] != null
        ? RelatedProductPriceVM.fromJson(json['price'])
        : null;
    ribbon = json['ribbon'] != null
        ? RelatedProductRibbonVM.fromJson(json['ribbon'])
        : null;

    images = json['images'] != null
        ? RelatedProductImageVM.fromJson(json['images'])
        : null;
    sTypename = json['__typename'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['_id'] = sId;
    data['productId'] = productId;
    data['name'] = name;
    data['description'] = description;
    data['type'] = type;
    data['url'] = url;
    data['moq'] = moq;
    data['isOutofstock'] = isOutofstock;
    data['isMultiple'] = isMultiple;
    data['showPrice'] = showPrice;
    data['showPriceRange'] = showPriceRange;
    data['imageId'] = imageId;
    data['priceType'] = priceType;
    data['isWishlist'] = isWishlist;
    data['wishlistCollection'] = wishlistCollection;
    data['showWishlist'] = showWishlist;
    if (price != null) {
      data['price'] = price!.toJson();
    }
    if (ribbon != null) {
      data['ribbon'] = ribbon!.toJson();
    }

    if (images != null) {
      data['images'] = images!.toJson();
    }
    data['__typename'] = sTypename;
    return data;
  }
}

class RelatedProductPriceVM {
  late final num? sellingPrice;
  late final num? mrp;
  late final num? discount;
  late final num? minPrice;
  late final num? maxPrice;
  late final String? currencySymbol;
  late final String? type;
  late final bool? isSamePrice;
  late final String? sTypename;

  RelatedProductPriceVM({
    required this.sellingPrice,
    required this.mrp,
    required this.currencySymbol,
    required this.discount,
    required this.minPrice,
    required this.maxPrice,
    required this.type,
    required this.isSamePrice,
    required this.sTypename,
  });

  RelatedProductPriceVM.fromJson(Map<String, dynamic> json) {
    sellingPrice = json['sellingPrice'] != null
        ? parseToDouble(json['sellingPrice'].toString())
        : 0;
    mrp = json['mrp'] != null ? parseToDouble(json['mrp'].toString()) : 0;
    discount = json['discount'] != null
        ? parseToDouble(json['discount'].toString())
        : 0;
    minPrice = json['minPrice'] != null
        ? parseToDouble(json['minPrice'].toString())
        : 0;
    maxPrice = json['maxPrice'] != null
        ? parseToDouble(json['maxPrice'].toString())
        : 0;
    type = json['type'];
    currencySymbol = json['currencySymbol'];
    isSamePrice = json['isSamePrice'];
    sTypename = json['__typename'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['sellingPrice'] = sellingPrice;
    data['mrp'] = mrp;
    data['discount'] = discount;
    data['minPrice'] = minPrice;
    data['maxPrice'] = maxPrice;
    data['currencySymbol'] = currencySymbol;
    data['type'] = type;
    data['isSamePrice'] = isSamePrice;
    data['__typename'] = sTypename;
    return data;
  }
}

class RelatedProductRibbonVM {
  late final String? name;
  late final String? colorCode;

  RelatedProductRibbonVM({required this.name, required this.colorCode});
  RelatedProductRibbonVM.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    colorCode = json['colorCode'];
  }
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['name'] = name;
    data['colorCode'] = colorCode;
    return data;
  }
}

class RelatedProductImageVM {
  late final String? imageName;
  late final int? position;
  late final String? sTypename;

  RelatedProductImageVM({
    required this.position,
    required this.imageName,
    required this.sTypename,
  });

  RelatedProductImageVM.fromJson(Map<String, dynamic> json) {
    position = json['position'];
    imageName = json['imageName'];
    sTypename = json['__typename'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['position'] = position;
    data['imageName'] = imageName;
    data['__typename'] = sTypename;
    return data;
  }
}

class CartProductDiscount {
  final String? title;
  final String? discountPrice;

  CartProductDiscount({this.title, this.discountPrice});

  factory CartProductDiscount.fromJson(Map<String, dynamic> json) =>
      CartProductDiscount(
        title: json['title'],
        discountPrice: json['discountPrice'].toString(),
      );

  Map<String, dynamic> toJson() => {
    'title': title,
    'discountPrice': discountPrice,
  };
}

class Cart {
  late final String? sId;
  late final String? setId;
  late final String? productId;
  late final String? sTypename;
  late final bool? isCustomizable;
  late final bool? setIsCustomizable;
  late final bool? isAssorted;
  late final String? productName;
  late final String? pricingType;
  late final String? url;
  late final String? variantId;
  late final int? moq;
  late final Price? price;
  late final bool? isWishlist;
  late final List? wishlistCollection;
  late final Image? image;
  late final int? quantity;
  late final num? totalPrice;
  late final num? priceWithoutDiscount;
  late final int? totalCartQuantity;
  late final SetQuantity? setQuantity;
  late final CartProductDiscount? discount;
  late final int? setQuantityValue;
  late final PackQuantity? packQuantity;
  late final CartPreferenceVariantVM? preferenceVariant;
  late final List<Variants>? variants;
  late final List<CartMetafieldVM>? metafields;
  late final bool? trackQuantity;
  late final bool? continueSellingWhenOutOfStock;
  late final List<CartProductVariantVM>? productVariant;

  Cart({
    required this.sId,
    required this.setId,
    required this.productId,
    required this.sTypename,
    required this.isCustomizable,
    required this.setIsCustomizable,
    required this.isAssorted,
    required this.productName,
    required this.setQuantityValue,
    required this.metafields,
    required this.variantId,
    required this.quantity,
    required this.url,
    required this.pricingType,
    required this.discount,
    required this.moq,
    required this.isWishlist,
    required this.wishlistCollection,
    required this.productVariant,
    required this.image,
    required this.price,
    required this.totalPrice,
    required this.priceWithoutDiscount,
    required this.totalCartQuantity,
    required this.setQuantity,
    required this.preferenceVariant,
    required this.packQuantity,
    required this.variants,
    required this.continueSellingWhenOutOfStock,
    required this.trackQuantity,
  });

  Cart.fromJson(Map<String, dynamic> json) {
    // print("object json =>>> ${json['packQuantity']}");
    sId = json['_id'];
    setId = json['setId'] ?? null;
    productId = json['productId'];
    sTypename = json['type'];
    isCustomizable = json['isCustomizable'];
    setIsCustomizable = json['setIsCustomizable'];
    isAssorted = json['isAssorted'];
    variantId = json['variantId'];
    productName = json['productName'];
    setQuantityValue = json['setQuantityValue'];
    quantity = json['quantity'];
    pricingType = json['pricingType'];
    url = json['url'];
    moq = json['moq'];
    price = json['price'] != null ? Price.fromJson(json['price']) : null;
    discount = json['discount'] != null
        ? CartProductDiscount.fromJson(json['discount'])
        : null;
    isWishlist = json['isWishlist'];
    wishlistCollection = json['wishlistCollection'];
    continueSellingWhenOutOfStock = json['continueSellingWhenOutOfStock'];
    trackQuantity = json['trackQuantity'];
    image = json['image'] != null ? Image.fromJson(json['image']) : null;
    totalPrice = json['totalPrice'] != null
        ? parseToDouble(json['totalPrice'].toString())
        : 0;
    priceWithoutDiscount = json['priceWithoutDiscount'] != null
        ? parseToDouble(json['priceWithoutDiscount'].toString())
        : 0;
    totalCartQuantity = json['totalCartQuantity'];
    setQuantity = json['setQuantity'] != null
        ? SetQuantity.fromJson(json['setQuantity'])
        : null;
    packQuantity = json['packQuantity'] != null
        ? PackQuantity.fromJson(json['packQuantity'])
        : null;
    preferenceVariant = json['preferenceVariant'] != null
        ? CartPreferenceVariantVM.fromJson(json['preferenceVariant'])
        : null;
    if (json['variants'] != null) {
      variants = <Variants>[];
      json['variants'].forEach((v) {
        variants!.add(Variants.fromJson(v));
      });
    } else {
      variants = [];
    }
    metafields = <CartMetafieldVM>[];
    if (json['metafields'] != null) {
      json['metafields'].forEach((v) {
        metafields!.add(CartMetafieldVM.fromJson(v));
      });
    }
    productVariant = <CartProductVariantVM>[];
    if (json['productVariant'] != null) {
      json['productVariant'].forEach((v) {
        productVariant!.add(CartProductVariantVM.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['_id'] = sId;
    data['setId'] = setId;
    data['productId'] = productId;
    data['type'] = sTypename;
    data['isCustomizable'] = isCustomizable;
    data['setIsCustomizable'] = setIsCustomizable;
    data['variantId'] = variantId;
    data['setQuantityValue'] = setQuantityValue;
    data['isAssorted'] = isAssorted;
    data['productName'] = productName;
    data['pricingType'] = pricingType;
    data['quantity'] = quantity;
    data['url'] = url;
    data['moq'] = moq;
    data['continueSellingWhenOutOfStock'] = continueSellingWhenOutOfStock;
    data['trackQuantity'] = trackQuantity;
    if (price != null) {
      data['price'] = price!.toJson();
    }
    if (discount != null) {
      data['discount'] = discount!.toJson();
    }
    data['isWishlist'] = isWishlist;
    data['wishlistCollection'] = wishlistCollection;
    if (image != null) {
      data['image'] = image!.toJson();
    }
    data['totalPrice'] = totalPrice;
    data['priceWithoutDiscount'] = priceWithoutDiscount;
    data['totalCartQuantity'] = totalCartQuantity;
    if (setQuantity != null) {
      data['setQuantity'] = setQuantity!.toJson();
    }
    if (preferenceVariant != null) {
      data['preferenceVariant'] = preferenceVariant!.toJson();
    }
    if (packQuantity != null) {
      data['packQuantity'] = packQuantity!.toJson();
    }
    if (variants != null) {
      data['variants'] = variants!.map((v) => v.toJson()).toList();
    }
    if (metafields != null) {
      data['metafields'] = metafields!.map((v) => v.toJson()).toList();
    }
    if (productVariant != null) {
      data['productVariant'] = productVariant!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class CartMetafieldVM {
  final String? customDataId;
  final String? definition;
  final String? namespace;
  final String? key;
  final String? customDatatype;
  final String? customDataValueType;
  final dynamic reference; // could be Map
  final dynamic references; // could be Map
  final String? id;

  CartMetafieldVM({
    this.customDataId,
    this.definition,
    this.namespace,
    this.key,
    this.customDatatype,
    this.customDataValueType,
    this.reference,
    this.references,
    this.id,
  });

  factory CartMetafieldVM.fromJson(Map<String, dynamic> json) =>
      CartMetafieldVM(
        customDataId: json['customDataId'],
        definition: json['definition'],
        namespace: json['namespace'],
        key: json['key'],
        customDatatype: json['customDatatype'],
        customDataValueType: json['customDataValueType'],
        reference: json['reference'],
        references: json['references'],
        id: json['_id'],
      );

  Map<String, dynamic> toJson() => {
    'customDataId': customDataId,
    'definition': definition,
    'namespace': namespace,
    'key': key,
    'customDatatype': customDatatype,
    'customDataValueType': customDataValueType,
    'reference': reference,
    'references': references,
    '_id': id,
  };
}

class CartPreferenceVariantVM {
  late final String? attributeLabelName;
  late final String? attributeFieldValue;

  CartPreferenceVariantVM({
    required this.attributeFieldValue,
    required this.attributeLabelName,
  });

  CartPreferenceVariantVM.fromJson(Map<String, dynamic> json) {
    attributeFieldValue = json['attributeFieldValue'];
    attributeLabelName = json['attributeLabelName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['attributeFieldValue'] = attributeFieldValue;
    data['attributeLabelName'] = attributeLabelName;
    return data;
  }
}

class CartProductVariantVM {
  late final String? attributeLabelName;
  late final String? attributeFieldValue;

  CartProductVariantVM({
    required this.attributeLabelName,
    required this.attributeFieldValue,
  });

  CartProductVariantVM.fromJson(Map<String, dynamic> json) {
    attributeLabelName = json['attributeLabelName'];
    attributeFieldValue = json['attributeFieldValue'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['attributeLabelName'] = attributeLabelName;
    data['attributeFieldValue'] = attributeFieldValue;
    return data;
  }
}

class CartProductPriceSummary {
  late final String? currencySymbol;
  late final num? subTotal;
  late final num? total;
  late final int? totalCartQuantity;
  late final num? discount;

  CartProductPriceSummary({
    required this.subTotal,
    required this.currencySymbol,
    required this.total,
    required this.totalCartQuantity,
    required this.discount,
  });

  CartProductPriceSummary.fromJson(Map<String, dynamic> json) {
    // print("CartProductPriceSummary json ${json}");
    currencySymbol = json['currencySymbol'];
    subTotal = json['subTotal'] != null
        ? parseToDouble(json['subTotal'].toString())
        : 0;
    total = json['total'] != null ? parseToDouble(json['total'].toString()) : 0;
    totalCartQuantity = json['totalCartQuantity'];

    discount = json['discount'] != null
        ? parseToDouble(json['discount'].toString())
        : 0;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['subTotal'] = subTotal;
    data['total'] = total;
    data['currencySymbol'] = currencySymbol;
    data['totalCartQuantity'] = totalCartQuantity;
    data['discount'] = discount;
    return data;
  }
}

class Price {
  late final String? currencySymbol;
  late final num? sellingPrice;
  late final num? mrp;
  late final num? discount;

  Price({
    required this.currencySymbol,
    required this.sellingPrice,
    required this.mrp,
    required this.discount,
  });

  Price.fromJson(Map<String, dynamic> json) {
    sellingPrice = json['sellingPrice'] != null
        ? parseToDouble(json['sellingPrice'].toString())
        : 0;
    currencySymbol = json['currencySymbol'];
    mrp = json['mrp'] != null ? parseToDouble(json['mrp'].toString()) : 0;
    discount = json['discount'] != null
        ? parseToDouble(json['discount'].toString())
        : 0;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['sellingPrice'] = sellingPrice;
    data['mrp'] = mrp;
    data['discount'] = discount;
    data['currencySymbol'] = currencySymbol;
    return data;
  }
}

class Image {
  late final String? imageName;
  late final String? imageId;

  Image({required this.imageId, required this.imageName});

  Image.fromJson(Map<String, dynamic> json) {
    // print("json data--->>1234 $json");
    imageId = json['imageId'];
    imageName = json['imageName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['imageId'] = imageId;
    data['imageName'] = imageName;
    return data;
  }
}

class PackQuantity {
  late final int? totalQuantity;
  late final String? variantType;
  late final List<PackSetQuantity>? setQuantities;

  PackQuantity({
    required this.totalQuantity,
    required this.variantType,
    required this.setQuantities,
  });

  PackQuantity.fromJson(Map<String, dynamic> json) {
    totalQuantity = json['totalQuantity'];
    variantType = json['variantType'];
    if (json['setQuantities'] != null) {
      setQuantities = <PackSetQuantity>[];
      json['setQuantities'].forEach((v) {
        setQuantities!.add(PackSetQuantity.fromJson(v));
      });
    } else {
      setQuantities = [];
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['totalQuantity'] = totalQuantity;
    data['variantType'] = variantType;
    if (setQuantities != null) {
      data['setQuantities'] = setQuantities!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class PackSetQuantity {
  late final String? attributeFieldValueId;
  late final String? attributeFieldValue;
  late final List<VariantQuantites>? variantQuantites;

  PackSetQuantity({
    required this.attributeFieldValueId,
    required this.attributeFieldValue,
    required this.variantQuantites,
  });

  PackSetQuantity.fromJson(Map<String, dynamic> json) {
    attributeFieldValueId = json['attributeFieldValueId'];
    attributeFieldValue = json['attributeFieldValue'];
    if (json['variantQuantites'] != null) {
      variantQuantites = <VariantQuantites>[];
      json['variantQuantites'].forEach((v) {
        variantQuantites!.add(VariantQuantites.fromJson(v));
      });
    } else {
      variantQuantites = [];
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['attributeFieldValueId'] = attributeFieldValueId;
    data['attributeFieldValue'] = attributeFieldValue;
    if (variantQuantites != null) {
      data['variantQuantites'] = variantQuantites!
          .map((v) => v.toJson())
          .toList();
    }
    return data;
  }
}

class SetQuantity {
  late final int? totalQuantity;
  late final String? variantType;
  late final List<VariantQuantites>? variantQuantites;

  SetQuantity({
    required this.totalQuantity,
    required this.variantType,
    required this.variantQuantites,
  });

  SetQuantity.fromJson(Map<String, dynamic> json) {
    // print("data SetQuantity---->>12345 $json");
    totalQuantity = json['totalQuantity'];
    variantType = json['variantType'];
    if (json['variantQuantites'] != null) {
      variantQuantites = <VariantQuantites>[];
      json['variantQuantites'].forEach((v) {
        variantQuantites!.add(VariantQuantites.fromJson(v));
      });
    } else {
      variantQuantites = [];
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['totalQuantity'] = totalQuantity;
    data['variantType'] = variantType;
    if (variantQuantites != null) {
      data['variantQuantites'] = variantQuantites!
          .map((v) => v.toJson())
          .toList();
    }
    return data;
  }
}

class VariantQuantites {
  late final String? attributeFieldValue;
  late final int? moq;
  late final num? sellingPrice;

  VariantQuantites({
    required this.attributeFieldValue,
    required this.moq,
    required this.sellingPrice,
  });

  VariantQuantites.fromJson(Map<String, dynamic> json) {
    // print("json VariantQuantites--->>> $json");
    attributeFieldValue = json['attributeFieldValue'];
    moq = json['moq'];
    sellingPrice = json['sellingPrice'] != null
        ? parseToDouble(json['sellingPrice'].toString())
        : 0;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['attributeFieldValue'] = attributeFieldValue;
    data['moq'] = moq;
    data['sellingPrice'] = sellingPrice;
    return data;
  }
}

class Variants {
  late final String? variantId;
  late final String? attributeFieldValue;
  late final double? sellingPrice;
  late final double? mrp;
  late final int? totalQuantity;
  late final bool? trackQuantity;
  late final bool? continueSellingWhenOutOfStock;
  late final int? quantity;
  late final int? moq;

  Variants({
    required this.variantId,
    required this.attributeFieldValue,
    required this.sellingPrice,
    required this.mrp,
    required this.totalQuantity,
    required this.quantity,
    required this.moq,
    required this.trackQuantity,
    required this.continueSellingWhenOutOfStock,
  });

  Variants.fromJson(Map<String, dynamic> json) {
    // print("json PackVariant--->>> $json");
    variantId = json['variantId'];
    attributeFieldValue = json['attributeFieldValue'];
    sellingPrice = json['sellingPrice']?.toDouble();
    mrp = json['mrp']?.toDouble();
    totalQuantity = json['totalQuantity'];
    quantity = json['quantity'];
    moq = json['moq'];
    trackQuantity = json['trackQuantity'];
    continueSellingWhenOutOfStock = json['continueSellingWhenOutOfStock'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['variantId'] = variantId;
    data['attributeFieldValue'] = attributeFieldValue;
    data['sellingPrice'] = sellingPrice;
    data['mrp'] = mrp;
    data['quantity'] = quantity;
    data['moq'] = moq;
    data['totalQuantity'] = totalQuantity;
    data['continueSellingWhenOutOfStock'] = continueSellingWhenOutOfStock;
    data['trackQuantity'] = trackQuantity;
    return data;
  }
}
