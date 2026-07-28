class RoomModel {
  const RoomModel({
    required this.id,
    required this.name,
    required this.iconCodePoint,
    required this.colorValue,
  });

  final String id;
  final String name;
  final int iconCodePoint;
  final int colorValue;

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'iconCodePoint': iconCodePoint,
        'colorValue': colorValue,
      };

  factory RoomModel.fromJson(Map<String, dynamic> json) {
    return RoomModel(
      id: json['id'] as String,
      name: json['name'] as String,
      iconCodePoint: json['iconCodePoint'] as int,
      colorValue: json['colorValue'] as int,
    );
  }
}

class ItemModel {
  const ItemModel({
    required this.id,
    required this.roomId,
    required this.name,
    required this.category,
    required this.price,
    required this.quantity,
    required this.purchaseDate,
    required this.warrantyDate,
    required this.modelNumber,
    required this.notes,
    required this.isFavorite,
  });

  final String id;
  final String roomId;
  final String name;
  final String category;
  final double price;
  final int quantity;
  final DateTime? purchaseDate;
  final DateTime? warrantyDate;
  final String modelNumber;
  final String notes;
  final bool isFavorite;

  double get totalValue => price * quantity;

  ItemModel copyWith({
    String? roomId,
    String? name,
    String? category,
    double? price,
    int? quantity,
    DateTime? purchaseDate,
    DateTime? warrantyDate,
    String? modelNumber,
    String? notes,
    bool? isFavorite,
  }) {
    return ItemModel(
      id: id,
      roomId: roomId ?? this.roomId,
      name: name ?? this.name,
      category: category ?? this.category,
      price: price ?? this.price,
      quantity: quantity ?? this.quantity,
      purchaseDate: purchaseDate ?? this.purchaseDate,
      warrantyDate: warrantyDate ?? this.warrantyDate,
      modelNumber: modelNumber ?? this.modelNumber,
      notes: notes ?? this.notes,
      isFavorite: isFavorite ?? this.isFavorite,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'roomId': roomId,
        'name': name,
        'category': category,
        'price': price,
        'quantity': quantity,
        'purchaseDate': purchaseDate?.toIso8601String(),
        'warrantyDate': warrantyDate?.toIso8601String(),
        'modelNumber': modelNumber,
        'notes': notes,
        'isFavorite': isFavorite,
      };

  factory ItemModel.fromJson(Map<String, dynamic> json) {
    return ItemModel(
      id: json['id'] as String,
      roomId: json['roomId'] as String,
      name: json['name'] as String,
      category: (json['category'] as String?) ?? 'Other',
      price: (json['price'] as num?)?.toDouble() ?? 0,
      quantity: (json['quantity'] as num?)?.toInt() ?? 1,
      purchaseDate: json['purchaseDate'] == null
          ? null
          : DateTime.tryParse(json['purchaseDate'] as String),
      warrantyDate: json['warrantyDate'] == null
          ? null
          : DateTime.tryParse(json['warrantyDate'] as String),
      modelNumber: (json['modelNumber'] as String?) ?? '',
      notes: (json['notes'] as String?) ?? '',
      isFavorite: (json['isFavorite'] as bool?) ?? false,
    );
  }
}
