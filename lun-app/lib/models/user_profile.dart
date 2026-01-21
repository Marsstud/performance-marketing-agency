import 'package:hive_flutter/hive_flutter.dart';

part 'user_profile.g.dart';

@HiveType(typeId: 5)
class UserProfile {
  UserProfile({
    required this.name,
    required this.birthDate,
    required this.gender,
    required this.goals,
    this.avatar = 'cat',
  });

  @HiveField(0)
  final String name;

  @HiveField(1)
  final DateTime birthDate;

  @HiveField(2)
  final Gender gender;

  @HiveField(3)
  final String goals;

  @HiveField(4)
  final String avatar;

  int get age => DateTime.now().year - birthDate.year;
}

@HiveType(typeId: 6)
enum Gender {
  @HiveField(0)
  male,
  @HiveField(1)
  female,
  @HiveField(2)
  other,
}
