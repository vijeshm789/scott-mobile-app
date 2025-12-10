class Customer {
  final String? id;
  final String name;
  final String email;
  final String phone;
  final List<Address> addresses;
  final String? gstNo;
  final String? profileImage;

  Customer({
    this.id,
    required this.name,
    required this.email,
    required this.phone,
    this.addresses = const [],
    this.gstNo,
    this.profileImage,
  });

  factory Customer.fromJson(Map<String, dynamic> json) {
    return Customer(
      id: json['id'],
      name: json['name'] ?? '',
      email: json['email'] ?? '',
      phone: json['phone'] ?? '',
      addresses: (json['addresses'] as List<dynamic>?)
              ?.map((a) => Address.fromJson(a))
              .toList() ??
          [],
      gstNo: json['gstNo'],
      profileImage: json['profileImage'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'phone': phone,
      'addresses': addresses.map((a) => a.toJson()).toList(),
      'gstNo': gstNo,
      'profileImage': profileImage,
    };
  }
}

class Address {
  final String? id;
  final String line1;
  final String? line2;
  final String city;
  final String state;
  final String pincode;

  Address({
    this.id,
    required this.line1,
    this.line2,
    required this.city,
    required this.state,
    required this.pincode,
  });

  factory Address.fromJson(Map<String, dynamic> json) {
    return Address(
      id: json['id'],
      line1: json['line1'] ?? '',
      line2: json['line2'],
      city: json['city'] ?? '',
      state: json['state'] ?? '',
      pincode: json['pincode'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'line1': line1,
      'line2': line2,
      'city': city,
      'state': state,
      'pincode': pincode,
    };
  }

  String get fullAddress {
    final parts = [
      line1,
      if (line2 != null && line2!.isNotEmpty) line2,
      '$city, $state, $pincode',
    ];
    return parts.join('\n');
  }
}
