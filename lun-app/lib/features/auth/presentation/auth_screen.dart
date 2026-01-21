import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:hive_flutter/hive_flutter.dart';

import '../../../models/user_auth.dart';
import '../../../services/hive_boxes.dart';

class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key});

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  String _selectedMethod = '';
  final _contactController = TextEditingController();
  final _codeController = TextEditingController();
  bool _codeSent = false;

  @override
  void initState() {
    super.initState();
    _checkExistingAuth();
  }

  void _checkExistingAuth() {
    final methodBox = Hive.box<String>(HiveBoxes.authMethod);
    final method = methodBox.get('auth_method');
    final userAuthBox = Hive.box<UserAuth>(HiveBoxes.userAuth);
    final auth = userAuthBox.get('auth');
    if (method != null) {
      setState(() {
        _selectedMethod = method;
        if (auth != null) {
          _contactController.text = auth.contact;
          _codeSent = true;
        }
      });
    }
  }

  void _selectMethod(String method) {
    final methodBox = Hive.box<String>(HiveBoxes.authMethod);
    methodBox.put('auth_method', method);
    setState(() {
      _selectedMethod = method;
      _contactController.clear();
      _codeSent = false;
    });
  }

  void _sendCode() {
    if (_contactController.text.isNotEmpty) {
      final auth = UserAuth(
        method: _selectedMethod,
        contact: _contactController.text,
      );
      final userAuthBox = Hive.box<UserAuth>(HiveBoxes.userAuth);
      userAuthBox.put('auth', auth);
      setState(() => _codeSent = true);
      // Simulate sending code
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Код отправлен на ${_contactController.text}')),
      );
    }
  }

  void _verifyCode() {
    if (_codeController.text.length == 4) {
      final userAuthBox = Hive.box<UserAuth>(HiveBoxes.userAuth);
      final auth = userAuthBox.get('auth')!;
      final updatedAuth = UserAuth(
        method: auth.method,
        contact: auth.contact,
        isVerified: true,
      );
      userAuthBox.put('auth', updatedAuth);
      context.go('/');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Авторизация')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            if (_selectedMethod.isEmpty) ...[
              const Text('Выберите способ входа'),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: () => _selectMethod('phone'),
                child: const Text('Войти по телефону'),
              ),
              const SizedBox(height: 8),
              ElevatedButton(
                onPressed: () => _selectMethod('email'),
                child: const Text('Войти по email'),
              ),
            ] else if (!_codeSent) ...[
              Text(
                  'Войти по ${_selectedMethod == 'phone' ? 'телефону' : 'email'}'),
              const SizedBox(height: 16),
              TextField(
                controller: _contactController,
                keyboardType: _selectedMethod == 'phone'
                    ? TextInputType.phone
                    : TextInputType.emailAddress,
                inputFormatters:
                    _selectedMethod == 'phone' ? [PhoneInputFormatter()] : [],
                decoration: InputDecoration(
                  labelText: _selectedMethod == 'phone' ? 'Телефон' : 'Email',
                  hintText: _selectedMethod == 'phone'
                      ? '+7 (XXX) XXX-XX-XX'
                      : 'example@email.com',
                ),
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: _sendCode,
                child: Text(
                    'Получить ${_selectedMethod == 'phone' ? 'SMS' : 'код'}'),
              ),
              const SizedBox(height: 8),
              TextButton(
                onPressed: () => setState(() => _selectedMethod = ''),
                child: const Text('Назад'),
              ),
            ] else ...[
              Text('Введите код, отправленный на ${_contactController.text}'),
              const SizedBox(height: 16),
              TextField(
                controller: _codeController,
                keyboardType: TextInputType.number,
                maxLength: 4,
                decoration: const InputDecoration(labelText: 'Код'),
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: _verifyCode,
                child: const Text('Войти'),
              ),
              const SizedBox(height: 8),
              TextButton(
                onPressed: () => setState(() => _codeSent = false),
                child: const Text('Изменить контакт'),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class PhoneInputFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
      TextEditingValue oldValue, TextEditingValue newValue) {
    final text = newValue.text.replaceAll(RegExp(r'\D'), '');
    String formatted = '';
    if (text.length > 0) formatted += '+7 ';
    if (text.length > 1)
      formatted += '(${text.substring(1, min(4, text.length))}';
    if (text.length > 4)
      formatted += ') ${text.substring(4, min(7, text.length))}';
    if (text.length > 7)
      formatted += '-${text.substring(7, min(9, text.length))}';
    if (text.length > 9)
      formatted += '-${text.substring(9, min(11, text.length))}';
    return TextEditingValue(
      text: formatted,
      selection: TextSelection.collapsed(offset: formatted.length),
    );
  }

  int min(int a, int b) => a < b ? a : b;
}
