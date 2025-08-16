import 'package:flutter/material.dart';

class LoginFromScreen extends StatefulWidget {
  const LoginFromScreen({super.key});

  @override
  State<LoginFromScreen> createState() => _LoginFromScreenState();
}

class _LoginFromScreenState extends State<LoginFromScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _emailController;
  late final TextEditingController _passwordController;
  String _savedEmail = '';
  String _savedPassword = '';

  @override
  void initState() {
    super.initState();
    _emailController = TextEditingController();
    _passwordController = TextEditingController();
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // โครงสร้าง UI จะอยู่ที่นี่
    return Scaffold(
      // โครงสร้างพื้นฐาน
      appBar: AppBar(title: const Text('ฟอร์มล็อกอิน')),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Form(
          // เพิ่มวิดเจ็ต Form
          key: _formKey, // กำหนด key
          child: Column(
            children: <Widget>[
              const Text(
                'กรุณาป้อนข้อมูลเข้าระบบ:',
                style: TextStyle(fontSize: 16),
              ),
              SizedBox(height: 20), // ตัวเว้นวรรค
              TextFormField(
                controller: _emailController,
                keyboardType: TextInputType.emailAddress,
                decoration: const InputDecoration(
                  labelText: 'อีเมล',
                  hintText: 'you@example.com',
                  prefixIcon: const Icon(Icons.email),
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'กรุณากรอกอีเมล';
                  }
                  if (!value.contains('@') || !value.contains('.')) {
                    return 'กรุณาป้อนที่อยู่อีเมลที่ถูกต้อง';
                  }
                  return null;
                },
                onSaved: (value) {
                  if (value != null) {
                    _savedEmail = value;
                  }
                },
              ),
              SizedBox(height: 15),
              TextFormField(
                controller: _passwordController,
                obscureText: true,
                decoration: const InputDecoration(
                  labelText: 'รหัสผ่าน',
                  hintText: 'กรุณากรอกรหัสผ่าน',
                  prefixIcon: const Icon(Icons.lock),
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'กรุณาป้อนรหัสผ่านของคุณ';
                  }
                  if (value.length < 6) {
                    return 'รหัสผ่านต้องมีอย่างน้อย 6 ตัวอักษร';
                  }
                  return null;
                },
                onSaved: (value) {
                  if (value != null) {
                    _savedPassword = value;
                  }
                },
              ),
              SizedBox(height: 15),
              ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState != null &&
                      _formKey.currentState!.validate()) {
                    _formKey.currentState!.save();
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('ฟอร์มถูกต้อง! กำลังประมวลผลข้อมูล...'),
                      ),
                    );
                    print('_savedEmail: $_savedEmail');
                    print('_savedPassword: $_savedPassword');
                  } else {
                    print('ข้อมูลไม่ถูกต้อง');
                  }
                },
                child: const Text('ล็อคอิน'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}