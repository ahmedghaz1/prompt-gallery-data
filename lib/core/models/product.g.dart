// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class ProductAdapter extends TypeAdapter<Product> {
  @override
  final int typeId = 0;

  @override
  Product read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return Product(
      id: fields[0] as String?,
      name: fields[1] as String,
      description: fields[2] as String,
      price: fields[3] as double,
      quantity: fields[4] as int,
      categoryId: fields[5] as String,
      barcode: fields[6] as String?,
      imagePath: fields[7] as String?,
      createdAt: fields[8] as DateTime?,
      updatedAt: fields[9] as DateTime?,
      costPrice: fields[10] as double?,
      weight: fields[11] as double?,
      unit: fields[12] as String?,
      minStockLevel: fields[13] as int?,
      isActive: fields[14] as bool,
      tags: (fields[15] as List?)?.cast<String>(),
      supplier: fields[16] as String?,
      expiryDate: fields[17] as DateTime?,
      location: fields[18] as String?,
      customFields: (fields[19] as Map?)?.cast<String, dynamic>(),
    );
  }

  @override
  void write(BinaryWriter writer, Product obj) {
    writer
      ..writeByte(20)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.name)
      ..writeByte(2)
      ..write(obj.description)
      ..writeByte(3)
      ..write(obj.price)
      ..writeByte(4)
      ..write(obj.quantity)
      ..writeByte(5)
      ..write(obj.categoryId)
      ..writeByte(6)
      ..write(obj.barcode)
      ..writeByte(7)
      ..write(obj.imagePath)
      ..writeByte(8)
      ..write(obj.createdAt)
      ..writeByte(9)
      ..write(obj.updatedAt)
      ..writeByte(10)
      ..write(obj.costPrice)
      ..writeByte(11)
      ..write(obj.weight)
      ..writeByte(12)
      ..write(obj.unit)
      ..writeByte(13)
      ..write(obj.minStockLevel)
      ..writeByte(14)
      ..write(obj.isActive)
      ..writeByte(15)
      ..write(obj.tags)
      ..writeByte(16)
      ..write(obj.supplier)
      ..writeByte(17)
      ..write(obj.expiryDate)
      ..writeByte(18)
      ..write(obj.location)
      ..writeByte(19)
      ..write(obj.customFields);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ProductAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}