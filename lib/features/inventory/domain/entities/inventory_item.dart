import 'package:equatable/equatable.dart';

class InventoryItem extends Equatable {
  final String id;
  final String title;
  const InventoryItem({required this.id, required this.title});

  @override
  List<Object?> get props => [id, title];
}
