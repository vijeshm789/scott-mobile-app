import 'customer.dart';
import 'product.dart';

class Order {
  final String? id;
  final String orderNo;
  final Customer customer;
  final List<OrderItem> items;
  final double subtotal;
  final double brandingCost;
  final double cgst;
  final double sgst;
  final double total;
  final String? deliveryDate;
  final String? deliveryTime;
  final OrderStatus status;
  final String? comment;
  final DateTime createdAt;
  final String? dueDate;
  final String? roadArea;
  final String? remarks;
  final String? termsAndConditions;

  Order({
    this.id,
    required this.orderNo,
    required this.customer,
    required this.items,
    required this.subtotal,
    this.brandingCost = 0.0,
    required this.cgst,
    required this.sgst,
    required this.total,
    this.deliveryDate,
    this.deliveryTime,
    this.status = OrderStatus.pending,
    this.comment,
    required this.createdAt,
    this.dueDate,
    this.roadArea,
    this.remarks,
    this.termsAndConditions,
  });

  factory Order.fromJson(Map<String, dynamic> json) {
    return Order(
      id: json['id'],
      orderNo: json['orderNo'] ?? '',
      customer: Customer.fromJson(json['customer'] ?? {}),
      items: (json['items'] as List<dynamic>?)
              ?.map((i) => OrderItem.fromJson(i))
              .toList() ??
          [],
      subtotal: (json['subtotal'] ?? 0).toDouble(),
      brandingCost: (json['brandingCost'] ?? 0).toDouble(),
      cgst: (json['cgst'] ?? 0).toDouble(),
      sgst: (json['sgst'] ?? 0).toDouble(),
      total: (json['total'] ?? 0).toDouble(),
      deliveryDate: json['deliveryDate'],
      deliveryTime: json['deliveryTime'],
      status: OrderStatus.values.firstWhere(
        (s) => s.toString() == 'OrderStatus.${json['status']}',
        orElse: () => OrderStatus.pending,
      ),
      comment: json['comment'],
      createdAt: DateTime.parse(json['createdAt'] ?? DateTime.now().toIso8601String()),
      dueDate: json['dueDate'],
      roadArea: json['roadArea'],
      remarks: json['remarks'],
      termsAndConditions: json['termsAndConditions'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'orderNo': orderNo,
      'customer': customer.toJson(),
      'items': items.map((i) => i.toJson()).toList(),
      'subtotal': subtotal,
      'brandingCost': brandingCost,
      'cgst': cgst,
      'sgst': sgst,
      'total': total,
      'deliveryDate': deliveryDate,
      'deliveryTime': deliveryTime,
      'status': status.toString().split('.').last,
      'comment': comment,
      'createdAt': createdAt.toIso8601String(),
      'dueDate': dueDate,
      'roadArea': roadArea,
      'remarks': remarks,
      'termsAndConditions': termsAndConditions,
    };
  }

  int get totalQuantity {
    return items.fold(0, (sum, item) => sum + item.totalQuantity);
  }
}

class OrderItem {
  final Product product;
  final Map<String, int> sizeQuantities; // size -> quantity

  OrderItem({
    required this.product,
    required this.sizeQuantities,
  });

  factory OrderItem.fromJson(Map<String, dynamic> json) {
    return OrderItem(
      product: Product.fromJson(json['product'] ?? {}),
      sizeQuantities: Map<String, int>.from(json['sizeQuantities'] ?? {}),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'product': product.toJson(),
      'sizeQuantities': sizeQuantities,
    };
  }

  int get totalQuantity {
    return sizeQuantities.values.fold(0, (sum, qty) => sum + qty);
  }

  double get itemTotal {
    return product.price * totalQuantity;
  }
}

enum OrderStatus {
  pending,
  confirmed,
  processing,
  completed,
  cancelled,
}

extension OrderStatusExtension on OrderStatus {
  String get displayName {
    switch (this) {
      case OrderStatus.pending:
        return 'Pending';
      case OrderStatus.confirmed:
        return 'Confirmed';
      case OrderStatus.processing:
        return 'Processing';
      case OrderStatus.completed:
        return 'Completed';
      case OrderStatus.cancelled:
        return 'Cancelled';
    }
  }
}
