// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_auth.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class UserAuthAdapter extends TypeAdapter<UserAuth> {
  @override
  final int typeId = 9;

  @override
  UserAuth read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return UserAuth(
      method: fields[0] as String,
      contact: fields[1] as String,
      isVerified: fields[2] as bool,
    );
  }

  @override
  void write(BinaryWriter writer, UserAuth obj) {
    writer
      ..writeByte(3)
      ..writeByte(0)
      ..write(obj.method)
      ..writeByte(1)
      ..write(obj.contact)
      ..writeByte(2)
      ..write(obj.isVerified);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is UserAuthAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
