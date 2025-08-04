// lib/models/order_model.dart

class Order {
  final String id;
  final DateTime createdAt;
  final String status;
  final double totalPrice;
  // Kelajakda kerak bo'lishi mumkin:
  // final List<OrderItem> items;

  Order({
    required this.id,
    required this.createdAt,
    required this.status,
    required this.totalPrice,
  });

  factory Order.fromJson(Map<String, dynamic> json) {
    return Order(
      id: json['id']?.toString() ?? '',
      createdAt:
          DateTime.tryParse(json['created_at']?.toString() ?? '') ??
          DateTime.now(),
      status: json['status']?.toString() ?? 'Yangi',
      totalPrice: (json['total_price'] as num?)?.toDouble() ?? 0.0,
    );
  }
}
