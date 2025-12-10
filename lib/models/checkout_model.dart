// ignore_for_file: prefer_collection_literals

CheckoutDataVM checkoutDataVMFromJson(dynamic str) =>
    (CheckoutDataVM.fromJson(str));
List<CheckoutAddressVM> checkoutAddressVMFromJson(dynamic str) =>
    List<CheckoutAddressVM>.from(str.map((x) => CheckoutAddressVM.fromJson(x)));

class CheckoutDataVM {
  late final CheckoutPriceSummaryVM? orderSummary;
  late final List<CartProductsVM> products;
  late final CheckoutShippingVM? shipping;

  CheckoutDataVM({
    required this.products,
    required this.orderSummary,
    required this.shipping,
  });

  CheckoutDataVM.fromJson(dynamic json) {
    orderSummary = json.orderSummary != null
        ? CheckoutPriceSummaryVM.fromJson(json.orderSummary)
        : null;
    shipping = json.shipping != null
        ? CheckoutShippingVM.fromJson(json.shipping)
        : null;
    if (json.products != null) {
      products = <CartProductsVM>[];
      json.products.forEach((v) {
        products.add(CartProductsVM.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    if (orderSummary != null) {
      data['orderSummary'] = orderSummary!.toJson();
    }
    if (shipping != null) {
      data['shipping'] = shipping!.toJson();
    }
    data['product'] = products.map((v) => v.toJson()).toList();
    return data;
  }
}

class CheckoutShippingVM {
  late final num? totalShippingPrice;
  late final List<ShippingRateVM>? shippingRates;
  late final String? selectedShippingRateId;

  CheckoutShippingVM({
    this.totalShippingPrice,
    this.shippingRates,
    this.selectedShippingRateId,
  });

  CheckoutShippingVM.fromJson(dynamic json) {
    totalShippingPrice = json.totalShippingPrice;
    if (json.shippingRates != null) {
      shippingRates = <ShippingRateVM>[];
      json.shippingRates.forEach((v) {
        shippingRates!.add(ShippingRateVM.fromJson(v));
      });
    } else {
      shippingRates = [];
    }
    selectedShippingRateId = json.selectedShippingRateId;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['totalShippingPrice'] = totalShippingPrice;
    if (shippingRates != null) {
      data['shippingRates'] = shippingRates!.map((v) => v.toJson()).toList();
    }
    data['selectedShippingRateId'] = selectedShippingRateId;
    return data;
  }
}

class ShippingRateVM {
  late final String? sId;
  late final String? title;
  late final String? description;
  late final num? price;

  ShippingRateVM({this.sId, this.title, this.description, this.price});

  ShippingRateVM.fromJson(dynamic json) {
    sId = json.sId;
    title = json.title;
    description = json.description;
    price = json.price;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['_id'] = sId;
    data['title'] = title;
    data['description'] = description;
    data['price'] = price;
    return data;
  }
}

class CartProductDiscount {
  final String? title;
  final String? discountPrice;

  CartProductDiscount({this.title, this.discountPrice});

  factory CartProductDiscount.fromJson(dynamic json) => CartProductDiscount(
    title: json.title,
    discountPrice: json.discountPrice.toString(),
  );

  Map<String, dynamic> toJson() => {
    'title': title,
    'discountPrice': discountPrice,
  };
}

class CartProductsVM {
  late final String? sId;
  late final String? setId;
  late final String? productId;
  late final String? type;
  late final bool? isCustomizable;
  late final bool? setIsCustomizable;
  late final bool? isAssorted;
  late final String? productName;
  late final String? pricingType;
  late final String? url;
  late final int? moq;
  late final int? setQuantityValue;
  late final CheckoutProductPriceVM? price;
  late final CartProductDiscount? discount;
  late final bool? isWishlist;
  late final List? wishlistCollection;
  late final CartProductImageVM? image;
  late final int? quantity;
  late final num? totalPrice;
  late final num? priceWithoutDiscount;
  late final int? totalCartQuantity;
  late final CheckoutSetQuantityVM? setQuantity;
  late final CheckoutPackQuantityVM? packQuantity;
  late final CheckoutPreferenceVariantVM? preferenceVariant;
  late final List<CheckoutVariantsVM>? variants;
  late final List<CheckoutProductVariantVM>? productVariant;

  CartProductsVM({
    required this.sId,
    required this.setId,
    required this.productId,
    required this.type,
    required this.isCustomizable,
    required this.setIsCustomizable,
    required this.isAssorted,
    required this.productName,
    required this.discount,
    required this.quantity,
    required this.pricingType,
    required this.url,
    required this.moq,
    required this.isWishlist,
    required this.wishlistCollection,
    required this.preferenceVariant,
    required this.image,
    required this.price,
    required this.setQuantityValue,
    required this.totalPrice,
    required this.priceWithoutDiscount,
    required this.totalCartQuantity,
    required this.setQuantity,
    required this.variants,
    required this.productVariant,
    required this.packQuantity,
  });

  CartProductsVM.fromJson(dynamic json) {
    sId = json.sId;
    setId = json.setId;
    productId = json.productId;
    type = json.type;
    isCustomizable = json.isCustomizable;
    isAssorted = json.isAssorted;
    setIsCustomizable = json.setIsCustomizable;
    setQuantityValue = json.setQuantityValue;
    productName = json.productName;
    quantity = json.quantity;
    pricingType = json.pricingType;
    url = json.url;
    moq = json.moq;
    price = json.price != null
        ? CheckoutProductPriceVM.fromJson(json.price)
        : null;
    discount = json.discount != null
        ? CartProductDiscount.fromJson(json.discount)
        : null;
    isWishlist = json.isWishlist;
    wishlistCollection = json.wishlistCollection;
    image = json.image != null ? CartProductImageVM.fromJson(json.image) : null;
    totalPrice = json.totalPrice;
    priceWithoutDiscount = json.priceWithoutDiscount;
    totalCartQuantity = json.totalCartQuantity;
    setQuantity = json.setQuantity != null
        ? CheckoutSetQuantityVM.fromJson(json.setQuantity)
        : null;
    packQuantity = json.packQuantity != null
        ? CheckoutPackQuantityVM.fromJson(json.packQuantity)
        : null;
    preferenceVariant = json.preferenceVariant != null
        ? CheckoutPreferenceVariantVM.fromJson(json.preferenceVariant)
        : null;
    if (json.variants != null) {
      variants = <CheckoutVariantsVM>[];
      json.variants.forEach((v) {
        variants!.add(CheckoutVariantsVM.fromJson(v));
      });
    } else {
      variants = [];
    }
    if (json.productVariant != null) {
      productVariant = <CheckoutProductVariantVM>[];
      json.productVariant.forEach((v) {
        productVariant!.add(CheckoutProductVariantVM.fromJson(v));
      });
    } else {
      productVariant = [];
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['_id'] = sId;
    data['setId'] = setId;
    data['productId'] = productId;
    data['type'] = type;
    data['isCustomizable'] = isCustomizable;
    data['setIsCustomizable'] = setIsCustomizable;
    data['setQuantityValue'] = setQuantityValue;
    data['isAssorted'] = isAssorted;
    data['productName'] = productName;
    data['quantity'] = quantity;
    data['pricingType'] = pricingType;
    data['url'] = url;
    data['moq'] = moq;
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
    if (productVariant != null) {
      data['productVariant'] = productVariant!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class CheckoutProductVariantVM {
  late final String? attributeLabelName;
  late final String? attributeFieldValue;

  CheckoutProductVariantVM({
    required this.attributeLabelName,
    required this.attributeFieldValue,
  });

  CheckoutProductVariantVM.fromJson(dynamic json) {
    attributeLabelName = json.attributeLabelName;
    attributeFieldValue = json.attributeFieldValue;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['attributeLabelName'] = attributeLabelName;
    data['attributeFieldValue'] = attributeFieldValue;
    return data;
  }
}

class CheckoutPreferenceVariantVM {
  late final String? attributeLabelName;
  late final String? attributeFieldValue;

  CheckoutPreferenceVariantVM({
    required this.attributeFieldValue,
    required this.attributeLabelName,
  });

  CheckoutPreferenceVariantVM.fromJson(dynamic json) {
    attributeFieldValue = json.attributeFieldValue;
    attributeLabelName = json.attributeLabelName;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['attributeFieldValue'] = attributeFieldValue;
    data['attributeLabelName'] = attributeLabelName;
    return data;
  }
}

class CheckoutTaxDetailsVM {
  late final String? labelName;
  late final num? amount;
  late final num? value;

  CheckoutTaxDetailsVM({
    required this.labelName,
    required this.amount,
    required this.value,
  });

  CheckoutTaxDetailsVM.fromJson(dynamic json) {
    labelName = json.labelName;
    amount = json.amount;
    value = json.value;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['subTotal'] = labelName;
    data['amount'] = amount;
    data['value'] = value;
    return data;
  }
}

class CheckoutPriceSummaryVM {
  late final num? subTotal;
  late final String? currencySymbol;
  late final num? total;
  late final int? totalCartQuantity;
  late final num? discount;
  late final num? totalTax;
  late final List<CheckoutTaxDetailsVM>? taxes;

  CheckoutPriceSummaryVM({
    required this.subTotal,
    required this.total,
    required this.totalCartQuantity,
    required this.currencySymbol,
    required this.discount,
    required this.totalTax,
    required this.taxes,
  });

  CheckoutPriceSummaryVM.fromJson(dynamic json) {
    subTotal = json.subTotal;
    total = json.total;
    totalCartQuantity = json.totalCartQuantity;
    currencySymbol = json.currencySymbol;
    totalTax = json.totalTax;
    discount = json.discount;
    if (json.taxes != null) {
      taxes = <CheckoutTaxDetailsVM>[];
      json.taxes.forEach((v) {
        taxes!.add(CheckoutTaxDetailsVM.fromJson(v));
      });
    } else {
      taxes = [];
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['subTotal'] = subTotal;
    data['total'] = total;
    data['totalCartQuantity'] = totalCartQuantity;
    data['currencySymbol'] = currencySymbol;
    data['discount'] = discount;
    data['totalTax'] = totalTax;
    if (taxes != null) {
      data['taxes'] = taxes!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class CheckoutProductPriceVM {
  late final num? sellingPrice;
  late final String? currencySymbol;
  late final num? mrp;
  late final num? discount;

  CheckoutProductPriceVM({
    required this.sellingPrice,
    required this.currencySymbol,
    required this.mrp,
    required this.discount,
  });

  CheckoutProductPriceVM.fromJson(dynamic json) {
    sellingPrice = json.sellingPrice;
    mrp = json.mrp;
    discount = json.discount;
    currencySymbol = json.currencySymbol;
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

class CartProductImageVM {
  late final String? imageName;
  late final String? imageId;

  CartProductImageVM({required this.imageId, required this.imageName});

  CartProductImageVM.fromJson(dynamic json) {
    imageId = json.imageId;
    imageName = json.imageName;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['imageId'] = imageId;
    data['imageName'] = imageName;
    return data;
  }
}

class CheckoutPackQuantityVM {
  late final int? totalQuantity;
  late final String? variantType;
  late final List<CheckoutPackSetQuantityVM>? setQuantities;

  CheckoutPackQuantityVM({
    required this.totalQuantity,
    required this.variantType,
    required this.setQuantities,
  });

  CheckoutPackQuantityVM.fromJson(dynamic json) {
    totalQuantity = json.totalQuantity;
    variantType = json.variantType;
    if (json.setQuantities != null) {
      setQuantities = <CheckoutPackSetQuantityVM>[];
      json.setQuantities.forEach((v) {
        setQuantities!.add(CheckoutPackSetQuantityVM.fromJson(v));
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

class CheckoutPackSetQuantityVM {
  late final String? attributeFieldValueId;
  late final String? attributeFieldValue;
  late final List<CheckoutVariantQuantitesVM>? variantQuantites;

  CheckoutPackSetQuantityVM({
    required this.attributeFieldValueId,
    required this.attributeFieldValue,
    required this.variantQuantites,
  });

  CheckoutPackSetQuantityVM.fromJson(dynamic json) {
    attributeFieldValueId = json.attributeFieldValueId;
    attributeFieldValue = json.attributeFieldValue;
    if (json.variantQuantites != null) {
      variantQuantites = <CheckoutVariantQuantitesVM>[];
      json.variantQuantites.forEach((v) {
        variantQuantites!.add(CheckoutVariantQuantitesVM.fromJson(v));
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

class CheckoutSetQuantityVM {
  late final int? totalQuantity;
  late final String? variantType;
  late final List<CheckoutVariantQuantitesVM>? variantQuantites;

  CheckoutSetQuantityVM({
    required this.totalQuantity,
    required this.variantType,
    required this.variantQuantites,
  });

  CheckoutSetQuantityVM.fromJson(dynamic json) {
    totalQuantity = json.totalQuantity;
    variantType = json.variantType;
    if (json.variantQuantites != null) {
      variantQuantites = <CheckoutVariantQuantitesVM>[];
      json.variantQuantites.forEach((v) {
        variantQuantites!.add(CheckoutVariantQuantitesVM.fromJson(v));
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

class CheckoutVariantQuantitesVM {
  late final String? attributeFieldValue;
  late final int? moq;
  late final num? sellingPrice;

  CheckoutVariantQuantitesVM({
    required this.attributeFieldValue,
    required this.moq,
    required this.sellingPrice,
  });

  CheckoutVariantQuantitesVM.fromJson(dynamic json) {
    attributeFieldValue = json.attributeFieldValue;
    moq = json.moq;
    sellingPrice = json.sellingPrice;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['attributeFieldValue'] = attributeFieldValue;
    data['moq'] = moq;
    data['sellingPrice'] = sellingPrice;
    return data;
  }
}

class CheckoutVariantsVM {
  late final String? variantId;
  late final String? attributeFieldValue;
  late final num? sellingPrice;
  late final int? totalQuantity;
  late final num? totalPrice;
  late final int? quantity;
  late final int? moq;

  CheckoutVariantsVM({
    required this.variantId,
    required this.attributeFieldValue,
    required this.sellingPrice,
    required this.totalQuantity,
    required this.quantity,
    required this.totalPrice,
    required this.moq,
  });

  CheckoutVariantsVM.fromJson(dynamic json) {
    variantId = json.variantId;
    attributeFieldValue = json.attributeFieldValue;
    sellingPrice = json.sellingPrice;
    totalQuantity = json.totalQuantity;
    quantity = json.quantity;
    totalPrice = json.totalPrice;
    moq = json.moq;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['variantId'] = variantId;
    data['attributeFieldValue'] = attributeFieldValue;
    data['sellingPrice'] = sellingPrice;
    data['quantity'] = quantity;
    data['totalQuantity'] = totalQuantity;
    data['totalPrice'] = totalPrice;
    data['moq'] = moq;
    return data;
  }
}

class CheckoutAddressVM {
  late final String? sId;
  late final String? city;
  late final String? country;
  late final String? contactName;
  late final String? emailId;
  late final String? mobileNumber;
  late final String? address;
  late final String? landmark;
  late final String? pinCode;
  late final String? state;
  late final bool? shippingAddress;
  late final bool? billingAddress;

  CheckoutAddressVM({
    required this.sId,
    required this.city,
    required this.country,
    required this.contactName,
    required this.emailId,
    required this.mobileNumber,
    required this.address,
    required this.landmark,
    required this.pinCode,
    required this.state,
    required this.shippingAddress,
    required this.billingAddress,
  });

  CheckoutAddressVM.fromJson(dynamic json) {
    sId = json.sId;
    city = json.city;
    country = json.country;
    contactName = json.contactName;
    emailId = json.emailId;
    mobileNumber = json.mobileNumber;
    address = json.address;
    landmark = json.landmark;
    pinCode = json.pinCode;
    state = json.state;
    shippingAddress = json.shippingAddress;
    billingAddress = json.billingAddress;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['_id'] = sId;
    data['city'] = city;
    data['country'] = country;
    data['contactName'] = contactName;
    data['emailId'] = emailId;
    data['mobileNumber'] = mobileNumber;
    data['address'] = address;
    data['landmark'] = landmark;
    data['pinCode'] = pinCode;
    data['state'] = state;
    data['shippingAddress'] = shippingAddress;
    data['billingAddress'] = billingAddress;
    return data;
  }
}
