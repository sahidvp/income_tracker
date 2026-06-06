import 'dart:convert';

class Income {
  final String id;
  final double amount;
  final String category;
  final String source;
  final DateTime date;
  final String paymentMethod;
  final String description;

  Income({
    required this.id,
    required this.amount,
    required this.category,
    required this.source,
    required this.date,
    required this.paymentMethod,
    this.description = '',
  });

  // Convert an Income object into a Map
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'amount': amount,
      'category': category,
      'source': source,
      'date': date.toIso8601String(),
      'paymentMethod': paymentMethod,
      'description': description,
    };
  }

  // Create an Income object from a Map
  factory Income.fromMap(Map<String, dynamic> map) {
    return Income(
      id: map['id'] ?? '',
      amount: (map['amount'] as num).toDouble(),
      category: map['category'] ?? 'Other',
      source: map['source'] ?? '',
      date: DateTime.parse(map['date'] ?? DateTime.now().toIso8601String()),
      paymentMethod: map['paymentMethod'] ?? 'Other',
      description: map['description'] ?? '',
    );
  }

  // Convert to JSON String
  String toJson() => json.encode(toMap());

  // Factory constructor from JSON String
  factory Income.fromJson(String sourceStr) => Income.fromMap(json.decode(sourceStr));

  // Copy with method to clone/modify objects
  Income copyWith({
    String? id,
    double? amount,
    String? category,
    String? source,
    DateTime? date,
    String? paymentMethod,
    String? description,
  }) {
    return Income(
      id: id ?? this.id,
      amount: amount ?? this.amount,
      category: category ?? this.category,
      source: source ?? this.source,
      date: date ?? this.date,
      paymentMethod: paymentMethod ?? this.paymentMethod,
      description: description ?? this.description,
    );
  }
}
