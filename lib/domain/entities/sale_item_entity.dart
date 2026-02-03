class SaleItemEntity {
  final int id;
  final int saleId;
  final int productId;
  final String productName;
  final int quantity;
  final double unitPrice;
  final double subtotal;
  final double gstAmount;
  final double totalAmount;

  const SaleItemEntity({
    required this.id,
    required this.saleId,
    required this.productId,
    required this.productName,
    required this.quantity,
    required this.unitPrice,
    required this.subtotal,
    required this.gstAmount,
    required this.totalAmount,
  });

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SaleItemEntity &&
          runtimeType == other.runtimeType &&
          id == other.id &&
          saleId == other.saleId &&
          productId == other.productId;

  @override
  int get hashCode => id.hashCode ^ saleId.hashCode ^ productId.hashCode;
}
