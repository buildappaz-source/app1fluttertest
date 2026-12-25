import '../../domain/entities/inventory_item.dart';

class InventoryItemModel extends InventoryItem {
  const InventoryItemModel({required super.id, required super.title});

  factory InventoryItemModel.fromJson(Map<String, dynamic> json) =>
      InventoryItemModel(id: json['id'] as String, title: json['title'] as String);
}
