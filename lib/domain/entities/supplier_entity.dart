class SupplierEntity {
  final int id;
  final int companyId;
  final String name;
  final String phone;
  final String email;
  final String address;
  final String gstNumber;
  final DateTime createdAt;
  final DateTime updatedAt;

  const SupplierEntity({
    required this.id,
    required this.companyId,
    required this.name,
    required this.phone,
    required this.email,
    required this.address,
    required this.gstNumber,
    required this.createdAt,
    required this.updatedAt,
  });

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is SupplierEntity &&
        other.id == id &&
        other.companyId == companyId &&
        other.name == name &&
        other.phone == phone &&
        other.email == email &&
        other.address == address &&
        other.gstNumber == gstNumber &&
        other.createdAt == createdAt &&
        other.updatedAt == updatedAt;
  }

  @override
  int get hashCode {
    return id.hashCode ^
        companyId.hashCode ^
        name.hashCode ^
        phone.hashCode ^
        email.hashCode ^
        address.hashCode ^
        gstNumber.hashCode ^
        createdAt.hashCode ^
        updatedAt.hashCode;
  }

  @override
  String toString() {
    return 'SupplierEntity(id: $id, name: $name, phone: $phone, email: $email)';
  }
}
