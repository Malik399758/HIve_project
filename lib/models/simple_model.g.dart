// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'simple_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class SimpleModelAdapter extends TypeAdapter<SimpleModel> {
  @override
  final int typeId = 0;

  @override
  SimpleModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return SimpleModel(
      title: fields[0] as String,
    );
  }

  @override
  void write(BinaryWriter writer, SimpleModel obj) {
    writer
      ..writeByte(1)
      ..writeByte(0)
      ..write(obj.title);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SimpleModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
