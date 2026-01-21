import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hive_flutter/hive_flutter.dart';

import '../../../models/user_profile.dart';
import '../../../services/hive_boxes.dart';

class ProfileSetupScreen extends StatefulWidget {
  const ProfileSetupScreen({super.key});

  @override
  State<ProfileSetupScreen> createState() => _ProfileSetupScreenState();
}

class _ProfileSetupScreenState extends State<ProfileSetupScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _goalsController = TextEditingController();
  DateTime? _birthDate;
  Gender? _gender;
  String _avatar = 'cat';

  @override
  void dispose() {
    _nameController.dispose();
    _goalsController.dispose();
    super.dispose();
  }

  Future<void> _selectDate(BuildContext context) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
    );
    if (picked != null) {
      setState(() => _birthDate = picked);
    }
  }

  void _submit() {
    if (_formKey.currentState!.validate() &&
        _birthDate != null &&
        _gender != null) {
      final profile = UserProfile(
        name: _nameController.text.trim(),
        birthDate: _birthDate!,
        gender: _gender!,
        goals: _goalsController.text.trim(),
        avatar: _avatar,
      );
      final box = Hive.box<UserProfile>(HiveBoxes.userProfile);
      box.put('profile', profile);
      context.go('/home');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Настройка профиля'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(labelText: 'Имя'),
                validator: (value) =>
                    value?.isEmpty ?? true ? 'Введите имя' : null,
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      _birthDate == null
                          ? 'Выберите дату рождения'
                          : 'Дата рождения: ${_birthDate!.toLocal().toString().split(' ')[0]}',
                    ),
                  ),
                  TextButton(
                    onPressed: () => _selectDate(context),
                    child: const Text('Выбрать'),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<Gender>(
                initialValue: _gender,
                decoration: const InputDecoration(labelText: 'Пол'),
                items: Gender.values.map((gender) {
                  return DropdownMenuItem(
                    value: gender,
                    child: Text(gender.name),
                  );
                }).toList(),
                onChanged: (value) => setState(() => _gender = value),
                validator: (value) => value == null ? 'Выберите пол' : null,
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<String>(
                value: _avatar,
                decoration: const InputDecoration(labelText: 'Аватар Lun'),
                items: const [
                  DropdownMenuItem(value: 'cat', child: Text('Кошка')),
                  DropdownMenuItem(value: 'dog', child: Text('Собака')),
                ],
                onChanged: (value) => setState(() => _avatar = value!),
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _goalsController,
                decoration: const InputDecoration(labelText: 'Основные цели'),
                maxLines: 3,
                validator: (value) =>
                    value?.isEmpty ?? true ? 'Введите цели' : null,
              ),
              const SizedBox(height: 32),
              ElevatedButton(
                onPressed: _submit,
                child: const Text('Сохранить'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
