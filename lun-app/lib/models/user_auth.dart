import 'package:hive_flutter/hive_flutter.dart';

part 'user_auth.g.dart';

@HiveType(typeId: 9)
class UserAuth {
  UserAuth({
    required this.method,
    required this.contact,
    this.isVerified = false,
  });

  @HiveField(0)
  final String method; // 'phone' or 'email'

  @HiveField(1)
  final String contact; // phone number or email

  @HiveField(2)
  final bool isVerified;
}
