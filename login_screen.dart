import 'package:flutter/material.dart';

class LoginScreen extends StatefulWidget {
  @override
  _LoginScreenState createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  // Состояние для иконки темы (светлая/темная)
  bool isDarkMode = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Верхние кнопки (Язык и Тема)
              Padding(
                padding: const EdgeInsets.only(top: 8.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    _buildCircleToolButton(Icons.translate, () {
                      // Логика смены языка
                    }),
                    SizedBox(width: 12),
                    // Обновленная иконка переключения темы согласно дизайну
                    _buildCircleToolButton(
                      isDarkMode ? Icons.wb_sunny_outlined : Icons.nightlight_round,
                          () {
                        setState(() {
                          isDarkMode = !isDarkMode;
                        });
                      },
                    ),
                  ],
                ),
              ),

              SizedBox(height: 40),

              // Логотип (Куб)
              Container(
                width: 70,
                height: 70,
                decoration: BoxDecoration(
                  border: Border.all(color: Color(0xFF1677FF), width: 2),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Icon(Icons.view_in_ar, size: 40, color: Color(0xFF1677FF)),
              ),

              SizedBox(height: 16),

              Text(
                'POS.TJ',
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.w500,
                  color: Color(0xFF2E3A59),
                  letterSpacing: 1.2,
                ),
              ),

              SizedBox(height: 32),

              Text(
                'Добро пожаловать! 👋',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF262626),
                ),
              ),

              SizedBox(height: 8),

              Text(
                'Лидер облачной автоматизации №1 в Таджикистане',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 13,
                  color: Color(0xFFBFBFBF),
                ),
              ),

              SizedBox(height: 48),

              // Поле Номер телефона
              TextField(
                keyboardType: TextInputType.phone,
                decoration: InputDecoration(
                  prefixIcon: Icon(Icons.phone_outlined, size: 20),
                  hintText: 'Номер телефона',
                  fillColor: Colors.white,
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: BorderSide(color: Color(0xFFF0F0F0)),
                  ),
                ),
              ),

              SizedBox(height: 16),

              // Поле Пароль
              TextField(
                obscureText: true,
                decoration: InputDecoration(
                  prefixIcon: Icon(Icons.lock_outline, size: 20),
                  hintText: 'Пароль',
                  fillColor: Colors.white,
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: BorderSide(color: Color(0xFFF0F0F0)),
                  ),
                ),
              ),

              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () => Navigator.pushNamed(context, '/forgot'),
                  child: Text(
                    'Забыли пароль?',
                    style: TextStyle(
                      color: Color(0xFF1677FF),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ),

              SizedBox(height: 16),

              // Кнопка Вход
              ElevatedButton(
                onPressed: () => Navigator.pushReplacementNamed(context, '/main'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xFF007AFF),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  elevation: 0,
                ),
                child: Text('Вход'),
              ),

              SizedBox(height: 80),

              // Регистрация
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'У вас нет учетной записи? ',
                    style: TextStyle(color: Color(0xFF262626), fontSize: 13),
                  ),
                  GestureDetector(
                    onTap: () {},
                    child: Text(
                      'Регистрация',
                      style: TextStyle(
                        color: Color(0xFF1677FF),
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCircleToolButton(IconData icon, VoidCallback onTap) {
    return Container(
      decoration: BoxDecoration(
        color: Color(0xFFF5F5F5),
        shape: BoxShape.circle,
      ),
      child: IconButton(
        icon: Icon(icon, size: 20, color: Color(0xFF595959)),
        onPressed: onTap,
      ),
    );
  }
}