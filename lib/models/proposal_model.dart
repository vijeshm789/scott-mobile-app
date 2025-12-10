MyProposalsVM myProposalVMFromJson(dynamic str) =>
    (MyProposalsVM.fromJson(str));
ProposalDetailVM proposalDetailVMFromJson(dynamic str) =>
    (ProposalDetailVM.fromJson(str));

class MyProposalsVM {
  late final int? count;
  late final int? totalPages;
  late final List<MyProposalDataVM> bookingData;

  MyProposalsVM({
    required this.bookingData,
    required this.count,
    required this.totalPages,
  });

  MyProposalsVM.fromJson(dynamic json) {
    count = json.count;
    totalPages = json.totalPages;
    if (json.bookingData != null) {
      bookingData = <MyProposalDataVM>[];
      json.bookingData.forEach((v) {
        bookingData.add(new MyProposalDataVM.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['count'] = this.count;
    data['totalPages'] = this.totalPages;
    if (data['bookingData'] != null)
      data['bookingData'] = this.bookingData.map((v) => v.toJson()).toList();
    return data;
  }
}

class MyProposalDataVM {
  late final String? sId;
  late final String? status;
  late final String? currencySymbol;
  late final String? creationDate;
  late final String? bookingNo;
  late final List<String>? productNames;
  late final num? totalPrice;

  MyProposalDataVM({
    required this.sId,
    required this.status,
    required this.creationDate,
    required this.currencySymbol,
    required this.productNames,
    required this.bookingNo,
    required this.totalPrice,
  });

  MyProposalDataVM.fromJson(dynamic json) {
    sId = json.sId;
    status = json.status;
    creationDate = json.creationDate;
    productNames = json.productNames != null
        ? List<String>.from(json.productNames)
        : [];
    currencySymbol = json.currencySymbol;
    bookingNo = json.bookingNo;
    totalPrice = json.totalPrice;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['_id'] = this.sId;
    data['status'] = this.status;
    data['creationDate'] = this.creationDate;
    data['currencySymbol'] = this.currencySymbol;
    data['productNames'] = this.productNames;
    data['bookingNo'] = this.bookingNo;
    data['totalPrice'] = this.totalPrice;
    return data;
  }
}

class ProposalPriceVM {
  late final String? currencySymbol;
  late final num? totalMrp;
  late final num? discount;
  late final num? subTotalPrice;
  late final num? totalPrice;
  late final num? totalGstPrice;

  ProposalPriceVM({
    required this.currencySymbol,
    required this.totalMrp,
    required this.subTotalPrice,
    required this.totalPrice,
    required this.discount,
    required this.totalGstPrice,
  });

  ProposalPriceVM.fromJson(dynamic json) {
    currencySymbol = json.currencySymbol;
    totalMrp = json.totalMrp;
    subTotalPrice = json.subTotalPrice;
    totalPrice = json.totalPrice;
    totalGstPrice = json.totalGstPrice;
    discount = json.discount;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['totalMrp'] = this.totalMrp;
    data['currencySymbol'] = this.currencySymbol;
    data['subTotalPrice'] = this.subTotalPrice;
    data['totalPrice'] = this.totalPrice;
    data['discount'] = this.discount;
    data['totalGstPrice'] = this.totalGstPrice;
    return data;
  }
}

class ProposalDetailVM {
  late final String? sId;
  late final ProposalAddressVM? billingAddress;
  late final ProposalAddressVM? shippingAddress;
  late final ProposalUserDetailsVM? user;
  late final ProposalPriceVM? price;
  late final ProposalFileVM? file;
  late final String? status;
  late final String? bookingNo;
  late final String? creationDate;
  late final String? paymentStatus;
  late final List<ProposalProductsVM> products;

  ProposalDetailVM({
    required this.sId,
    required this.billingAddress,
    required this.shippingAddress,
    required this.user,
    required this.price,
    required this.status,
    required this.file,
    required this.bookingNo,
    required this.creationDate,
    required this.paymentStatus,
    required this.products,
  });

  ProposalDetailVM.fromJson(dynamic json) {
    sId = json.sId;
    status = json.status;
    bookingNo = json.bookingNo;
    creationDate = json.creationDate;
    paymentStatus = json.paymentStatus;
    billingAddress = json.billingAddress != null
        ? new ProposalAddressVM.fromJson(json.billingAddress)
        : null;
    shippingAddress = json.shippingAddress != null
        ? new ProposalAddressVM.fromJson(json.shippingAddress)
        : null;
    file = json.file != null ? new ProposalFileVM.fromJson(json.file) : null;
    user = json.user != null
        ? new ProposalUserDetailsVM.fromJson(json.user)
        : null;
    price = json.price != null
        ? new ProposalPriceVM.fromJson(json.price)
        : null;

    if (json.products != null) {
      products = <ProposalProductsVM>[];
      json.products.forEach((v) {
        products.add(new ProposalProductsVM.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['sId'] = this.sId;
    data['status'] = this.status;
    data['bookingNo'] = this.bookingNo;
    data['creationDate'] = this.creationDate;
    data['paymentStatus'] = this.paymentStatus;
    if (this.billingAddress != null) {
      data['billingAddress'] = this.billingAddress!.toJson();
    }
    if (this.shippingAddress != null) {
      data['shippingAddress'] = this.shippingAddress!.toJson();
    }
    if (this.file != null) {
      data['file'] = this.file!.toJson();
    }
    if (this.user != null) {
      data['user'] = this.user!.toJson();
    }
    if (this.price != null) {
      data['price'] = this.price!.toJson();
    }
    if (data['products'] != null)
      data['products'] = this.products.map((v) => v.toJson()).toList();
    return data;
  }
}

class ProposalProductsVM {
  late final String? sId;
  late final String? setId;
  late final String? productId;
  late final String? type;
  late final bool? isCustomizable;
  late final bool? setIsCustomizable;
  late final bool? isAssorted;
  late final String? productName;
  late final String? url;
  late final int? moq;
  late final int? setMoqPieces;
  late final ProposalProductPriceVM? price;
  late final ProposalProductDiscountVM? productDiscount;
  late final bool? isWishlist;
  late final String? pricingType;
  late final List? wishlistCollection;
  late final ProposalProductImageVM? image;
  late final ProposalPreferenceVariantVM? preferenceVariant;
  late final int? quantity;
  late final num? totalPrice;
  late final num? priceWithoutDiscount;
  late final int? totalCartQuantity;
  late final int? setQuantityValue;
  late final ProposalSetQuantityVM? setQuantity;
  late final ProposalPackQuantityVM? packQuantity;
  late final List<PoposalVariantsVM>? variants;
  late final List<ProposalProductVariantVM>? productVariant;

  ProposalProductsVM({
    required this.sId,
    required this.setId,
    required this.productId,
    required this.type,
    required this.isCustomizable,
    required this.pricingType,
    required this.productDiscount,
    required this.setIsCustomizable,
    required this.isAssorted,
    required this.productName,
    required this.quantity,
    required this.url,
    required this.moq,
    required this.setMoqPieces,
    required this.isWishlist,
    required this.wishlistCollection,
    required this.image,
    required this.preferenceVariant,
    required this.setQuantityValue,
    required this.price,
    required this.totalPrice,
    required this.priceWithoutDiscount,
    required this.totalCartQuantity,
    required this.setQuantity,
    required this.variants,
    required this.packQuantity,
    required this.productVariant,
  });

  ProposalProductsVM.fromJson(dynamic json) {
    sId = json.sId;
    setId = json.setId;
    productId = json.productId;
    type = json.type;
    isCustomizable = json.isCustomizable;
    pricingType = json.pricingType;
    setIsCustomizable = json.setIsCustomizable;
    isAssorted = json.isAssorted;
    productName = json.productName;
    quantity = json.quantity;
    url = json.url;
    moq = json.moq;
    price = json.price != null
        ? new ProposalProductPriceVM.fromJson(json.price)
        : null;
    productDiscount = json.productDiscount != null
        ? new ProposalProductDiscountVM.fromJson(json.productDiscount)
        : null;
    isWishlist = json.isWishlist;
    wishlistCollection = json.wishlistCollection;
    image = json.image != null
        ? new ProposalProductImageVM.fromJson(json.image)
        : null;
    preferenceVariant = json.preferenceVariant != null
        ? new ProposalPreferenceVariantVM.fromJson(json.preferenceVariant)
        : null;
    totalPrice = json.totalPrice;
    priceWithoutDiscount = json.priceWithoutDiscount;
    totalCartQuantity = json.totalCartQuantity;
    setQuantity = json.type == 'set' && json.setQuantity != null
        ? new ProposalSetQuantityVM.fromJson(json.setQuantity)
        : null;
    setQuantityValue = json.type == 'pack' && json.setQuantity != null
        ? json.setQuantity
        : 0;
    setMoqPieces = json.setMoqPieces;
    packQuantity = json.packQuantity != null
        ? new ProposalPackQuantityVM.fromJson(json.packQuantity)
        : null;
    if (json.variants != null) {
      variants = <PoposalVariantsVM>[];
      json.variants.forEach((v) {
        variants!.add(new PoposalVariantsVM.fromJson(v));
      });
    } else {
      variants = [];
    }
    if (json.productVariant != null) {
      productVariant = <ProposalProductVariantVM>[];
      json.productVariant.forEach((v) {
        productVariant!.add(new ProposalProductVariantVM.fromJson(v));
      });
    } else {
      productVariant = [];
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['_id'] = this.sId;
    data['setId'] = this.setId;
    data['productId'] = this.productId;
    data['type'] = this.type;
    data['isCustomizable'] = this.isCustomizable;
    data['pricingType'] = this.pricingType;
    data['setIsCustomizable'] = this.setIsCustomizable;
    data['isAssorted'] = this.isAssorted;
    data['productName'] = this.productName;
    data['quantity'] = this.quantity;
    data['url'] = this.url;
    data['moq'] = this.moq;
    data['setQuantityValue'] = this.setQuantityValue;
    data['setMoqPieces'] = this.setMoqPieces;
    if (this.price != null) {
      data['price'] = this.price!.toJson();
    }
    if (this.productDiscount != null) {
      data['productDiscount'] = this.productDiscount!.toJson();
    }
    data['isWishlist'] = this.isWishlist;
    data['wishlistCollection'] = this.wishlistCollection;
    if (this.image != null) {
      data['image'] = this.image!.toJson();
    }
    if (this.preferenceVariant != null) {
      data['preferenceVariant'] = this.preferenceVariant!.toJson();
    }
    data['totalPrice'] = this.totalPrice;
    data['priceWithoutDiscount'] = this.priceWithoutDiscount;
    data['totalCartQuantity'] = this.totalCartQuantity;
    if (this.setQuantity != null) {
      data['setQuantity'] = this.setQuantity!.toJson();
    }
    if (this.packQuantity != null) {
      data['packQuantity'] = this.packQuantity!.toJson();
    }
    if (this.variants != null) {
      data['variants'] = this.variants!.map((v) => v.toJson()).toList();
    }
    if (this.productVariant != null) {
      data['productVariant'] = this.productVariant!
          .map((v) => v.toJson())
          .toList();
    }
    return data;
  }
}

class ProposalProductDiscountVM {
  final String? title;
  final String? discountPrice;

  ProposalProductDiscountVM({this.title, this.discountPrice});

  factory ProposalProductDiscountVM.fromJson(dynamic json) =>
      ProposalProductDiscountVM(
        title: json.title != null ? json.title : json.code,
        discountPrice: json.discountPrice,
      );

  Map<String, dynamic> toJson() => {
    'title': title,
    'discountPrice': discountPrice,
  };
}

class ProposalPreferenceVariantVM {
  late final String? attributeLabelName;
  late final String? attributeFieldValue;

  ProposalPreferenceVariantVM({
    required this.attributeFieldValue,
    required this.attributeLabelName,
  });

  ProposalPreferenceVariantVM.fromJson(dynamic json) {
    attributeFieldValue = json.attributeFieldValue;
    attributeLabelName = json.attributeLabelName;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['attributeFieldValue'] = this.attributeFieldValue;
    data['attributeLabelName'] = this.attributeLabelName;
    return data;
  }
}

class ProposalProductPriceVM {
  late final String? currencySymbol;
  late final num? sellingPrice;
  late final num? mrp;
  late final num? discount;

  ProposalProductPriceVM({
    required this.sellingPrice,
    required this.currencySymbol,
    required this.mrp,
    required this.discount,
  });

  ProposalProductPriceVM.fromJson(dynamic json) {
    sellingPrice = json.sellingPrice;
    currencySymbol = json.currencySymbol;
    mrp = json.mrp;
    discount = json.discount;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['sellingPrice'] = this.sellingPrice;
    data['mrp'] = this.mrp;
    data['currencySymbol'] = this.currencySymbol;
    data['discount'] = this.discount;
    return data;
  }
}

class ProposalProductImageVM {
  late final String? imageName;
  late final String? imageId;

  ProposalProductImageVM({required this.imageId, required this.imageName});

  ProposalProductImageVM.fromJson(dynamic json) {
    imageId = json.imageId;
    imageName = json.imageName;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['imageId'] = this.imageId;
    data['imageName'] = this.imageName;
    return data;
  }
}

class ProposalPackQuantityVM {
  late final int? totalQuantity;
  late final String? variantType;
  late final List<BookingPackSetQuantity>? setQuantities;

  ProposalPackQuantityVM({
    required this.totalQuantity,
    required this.variantType,
    required this.setQuantities,
  });

  ProposalPackQuantityVM.fromJson(dynamic json) {
    totalQuantity = json.totalQuantity;
    variantType = json.variantType;
    if (json.setQuantities != null) {
      setQuantities = <BookingPackSetQuantity>[];
      json.setQuantities.forEach((v) {
        setQuantities!.add(new BookingPackSetQuantity.fromJson(v));
      });
    } else {
      setQuantities = [];
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['totalQuantity'] = this.totalQuantity;
    data['variantType'] = this.variantType;
    if (this.setQuantities != null) {
      data['setQuantities'] = this.setQuantities!
          .map((v) => v.toJson())
          .toList();
    }
    return data;
  }
}

class BookingPackSetQuantity {
  late final String? attributeFieldValueId;
  late final String? attributeFieldValue;
  late final List<BookingVariantQuantites>? variantQuantites;

  BookingPackSetQuantity({
    required this.attributeFieldValueId,
    required this.attributeFieldValue,
    required this.variantQuantites,
  });

  BookingPackSetQuantity.fromJson(dynamic json) {
    attributeFieldValueId = json.attributeFieldValueId;
    attributeFieldValue = json.attributeFieldValue;
    if (json.variantQuantites != null) {
      variantQuantites = <BookingVariantQuantites>[];
      json.variantQuantites.forEach((v) {
        variantQuantites!.add(new BookingVariantQuantites.fromJson(v));
      });
    } else {
      variantQuantites = [];
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['attributeFieldValueId'] = this.attributeFieldValueId;
    data['attributeFieldValue'] = this.attributeFieldValue;
    if (this.variantQuantites != null) {
      data['variantQuantites'] = this.variantQuantites!
          .map((v) => v.toJson())
          .toList();
    }
    return data;
  }
}

class ProposalSetQuantityVM {
  late final int? totalQuantity;
  late final String? variantType;
  late final List<BookingVariantQuantites>? variantQuantites;

  ProposalSetQuantityVM({
    required this.totalQuantity,
    required this.variantType,
    required this.variantQuantites,
  });

  ProposalSetQuantityVM.fromJson(dynamic json) {
    totalQuantity = json.totalQuantity;
    variantType = json.variantType;
    if (json.variantQuantites != null) {
      variantQuantites = <BookingVariantQuantites>[];
      json.variantQuantites.forEach((v) {
        variantQuantites!.add(new BookingVariantQuantites.fromJson(v));
      });
    } else {
      variantQuantites = [];
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['totalQuantity'] = this.totalQuantity;
    data['variantType'] = this.variantType;
    if (this.variantQuantites != null) {
      data['variantQuantites'] = this.variantQuantites!
          .map((v) => v.toJson())
          .toList();
    }
    return data;
  }
}

class BookingVariantQuantites {
  late final String? attributeFieldValue;
  late final int? moq;
  late final num? sellingPrice;

  BookingVariantQuantites({
    required this.attributeFieldValue,
    required this.moq,
    required this.sellingPrice,
  });

  BookingVariantQuantites.fromJson(dynamic json) {
    attributeFieldValue = json.attributeFieldValue;
    moq = json.moq;
    sellingPrice = json.sellingPrice;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['attributeFieldValue'] = this.attributeFieldValue;
    data['moq'] = this.moq;
    data['sellingPrice'] = this.sellingPrice;
    return data;
  }
}

class ProposalProductVariantVM {
  late final String? attributeLabelName;
  late final String? attributeFieldValue;

  ProposalProductVariantVM({
    required this.attributeLabelName,
    required this.attributeFieldValue,
  });

  ProposalProductVariantVM.fromJson(dynamic json) {
    attributeLabelName = json.attributeLabelName;
    attributeFieldValue = json.attributeFieldValue;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['attributeLabelName'] = this.attributeLabelName;
    data['attributeFieldValue'] = this.attributeFieldValue;
    return data;
  }
}

class ProposalFileVM {
  late final String? quotationUrl;
  late final String? invoiceUrl;

  ProposalFileVM({required this.quotationUrl, required this.invoiceUrl});

  ProposalFileVM.fromJson(dynamic json) {
    quotationUrl = json.quotationUrl;
    invoiceUrl = json.invoiceUrl;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['quotationUrl'] = this.quotationUrl;
    data['invoiceUrl'] = this.invoiceUrl;
    return data;
  }
}

class PoposalVariantsVM {
  late final String? variantId;
  late final String? attributeFieldValue;
  late final num? sellingPrice;
  late final num? totalPrice;
  late final int? totalQuantity;
  late final int? quantity;
  late final int? moq;

  PoposalVariantsVM({
    required this.variantId,
    required this.attributeFieldValue,
    required this.sellingPrice,
    required this.totalPrice,
    required this.totalQuantity,
    required this.quantity,
    required this.moq,
  });

  PoposalVariantsVM.fromJson(dynamic json) {
    variantId = json.variantId;
    attributeFieldValue = json.attributeFieldValue;
    sellingPrice = json.sellingPrice;
    totalPrice = json.totalPrice;
    totalQuantity = json.totalQuantity;
    quantity = json.quantity;
    moq = json.moq;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['variantId'] = this.variantId;
    data['attributeFieldValue'] = this.attributeFieldValue;
    data['sellingPrice'] = this.sellingPrice;
    data['quantity'] = this.quantity;
    data['totalQuantity'] = this.totalQuantity;
    data['moq'] = this.moq;
    return data;
  }
}

class ProposalUserDetailsVM {
  late final String? sId;
  late final String? firstName;
  late final String? lastName;
  late final String? name;
  late final String? emailId;
  late final String? mobileNumber;

  ProposalUserDetailsVM({
    required this.sId,
    required this.firstName,
    required this.lastName,
    required this.name,
    required this.emailId,
    required this.mobileNumber,
  });

  ProposalUserDetailsVM.fromJson(dynamic json) {
    sId = json.sId;
    firstName = json.firstName;
    lastName = json.lastName;
    name = json.name;
    emailId = json.emailId;
    mobileNumber = json.mobileNumber;
  }
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['_id'] = this.sId;
    data['firstName'] = this.firstName;
    data['lastName'] = this.lastName;
    data['name'] = this.name;
    data['emailId'] = this.emailId;
    data['mobileNumber'] = this.mobileNumber;
    return data;
  }
}

class ProposalAddressVM {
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

  ProposalAddressVM({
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
  });

  ProposalAddressVM.fromJson(dynamic json) {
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
  }
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['_id'] = this.sId;
    data['city'] = this.city;
    data['country'] = this.country;
    data['contactName'] = this.contactName;
    data['emailId'] = this.emailId;
    data['mobileNumber'] = this.mobileNumber;
    data['address'] = this.address;
    data['landmark'] = this.landmark;
    data['pinCode'] = this.pinCode;
    data['state'] = this.state;
    return data;
  }
}
