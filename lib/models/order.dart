import 'cart_item.dart';
import 'address.dart';
import 'product.dart';

enum OrderStatus { placed, processing, shipped, delivered }

extension OrderStatusX on OrderStatus {
  String get label {
    switch (this) {
      case OrderStatus.placed:
        return 'Order Placed';
      case OrderStatus.processing:
        return 'Processing';
      case OrderStatus.shipped:
        return 'Shipped';
      case OrderStatus.delivered:
        return 'Delivered';
    }
  }

  /// Next status in the simulated tracking pipeline, or null if this
  /// is already the final status.
  OrderStatus? get next {
    const order = OrderStatus.values;
    final i = order.indexOf(this);
    return i + 1 < order.length ? order[i + 1] : null;
  }
}

/// Snapshot of a single purchased line item, decoupled from the live
/// [Product] catalog so order history stays accurate even if catalog
/// data changes later.
class OrderLine {
  final String productId;
  final String productName;
  final double unitPrice;
  final int quantity;
  final String? selectedSize;
  final String? selectedColor;

  const OrderLine({
    required this.productId,
    required this.productName,
    required this.unitPrice,
    required this.quantity,
    this.selectedSize,
    this.selectedColor,
  });

  double get lineTotal => unitPrice * quantity;

  factory OrderLine.fromCartItem(CartItem item) => OrderLine(
        productId: item.product.id,
        productName: item.product.name,
        unitPrice: item.product.price,
        quantity: item.quantity,
        selectedSize: item.selectedSize,
        selectedColor: item.selectedColor,
      );

  Map<String, dynamic> toJson() => {
        'productId': productId,
        'productName': productName,
        'unitPrice': unitPrice,
        'quantity': quantity,
        'selectedSize': selectedSize,
        'selectedColor': selectedColor,
      };

  static OrderLine fromJson(Map<String, dynamic> json) => OrderLine(
        productId: json['productId'] as String,
        productName: json['productName'] as String,
        unitPrice: (json['unitPrice'] as num).toDouble(),
        quantity: (json['quantity'] as num).toInt(),
        selectedSize: json['selectedSize'] as String?,
        selectedColor: json['selectedColor'] as String?,
      );
}

class Order {
  final String id;
  final DateTime placedAt;
  final List<OrderLine> lines;
  final double subtotal;
  final double shipping;
  final double total;
  final ShippingDetails shippingDetails;
  final OrderStatus status;

  const Order({
    required this.id,
    required this.placedAt,
    required this.lines,
    required this.subtotal,
    required this.shipping,
    required this.total,
    required this.shippingDetails,
    required this.status,
  });

  Order copyWith({OrderStatus? status}) => Order(
        id: id,
        placedAt: placedAt,
        lines: lines,
        subtotal: subtotal,
        shipping: shipping,
        total: total,
        shippingDetails: shippingDetails,
        status: status ?? this.status,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'placedAt': placedAt.toIso8601String(),
        'lines': lines.map((l) => l.toJson()).toList(),
        'subtotal': subtotal,
        'shipping': shipping,
        'total': total,
        'shippingDetails': shippingDetails.toJson(),
        'status': status.name,
      };

  static Order fromJson(Map<String, dynamic> json) => Order(
        id: json['id'] as String,
        placedAt: DateTime.parse(json['placedAt'] as String),
        lines: (json['lines'] as List)
            .map((l) => OrderLine.fromJson(Map<String, dynamic>.from(l)))
            .toList(),
        subtotal: (json['subtotal'] as num).toDouble(),
        shipping: (json['shipping'] as num).toDouble(),
        total: (json['total'] as num).toDouble(),
        shippingDetails:
            ShippingDetails.fromJson(Map<String, dynamic>.from(json['shippingDetails'])),
        status: OrderStatus.values.firstWhere(
          (s) => s.name == json['status'],
          orElse: () => OrderStatus.placed,
        ),
      );
}
