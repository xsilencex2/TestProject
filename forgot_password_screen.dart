import 'package:flutter/material.dart';

class ForgotPasswordScreen extends StatefulWidget {
  @override
  _ForgotPasswordScreenState createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  int step = 0; // 0: Номер телефона, 1: Метод, 2: OTP, 3: Новый пароль
  final List<TextEditingController> otpControllers = List.generate(4, (_) => TextEditingController());
  final List<FocusNode> otpFocusNodes = List.generate(4, (_) => FocusNode());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios_new, size: 20, color: Color(0xFF262626)),
          onPressed: () {
            if (step > 0) setState(() => step--);
            else Navigator.pop(context);
          },
        ),
        title: Text(
          _getTitle(),
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600, color: Color(0xFF262626)),
        ),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.white,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 16),
              Text(
                _getSubtitle(),
                style: TextStyle(fontSize: 14, color: Color(0xFF8C8C8C), height: 1.5),
              ),
              SizedBox(height: 32),

              if (step == 0) _buildPhoneStep(),
              if (step == 1) _buildMethodStep(),
              if (step == 2) _buildOtpStep(),
              if (step == 3) _buildNewPasswordStep(),

              SizedBox(height: 32),

              ElevatedButton(
                onPressed: () {
                  if (step < 3) setState(() => step++);
                  else Navigator.pushReplacementNamed(context, '/');
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xFF007AFF),
                  minimumSize: Size(double.infinity, 54),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  elevation: 0,
                ),
                child: Text(
                  step == 3 ? 'Сохранить' : 'Продолжить',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: Colors.white),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _getTitle() {
    switch (step) {
      case 0: return 'Забыли пароль?';
      case 1: return 'Способ сброса';
      case 2: return 'Код подтверждения';
      case 3: return 'Новый пароль';
      default: return '';
    }
  }

  String _getSubtitle() {
    switch (step) {
      case 0: return 'Введите ваш номер телефона, мы отправим вам код для восстановления доступа.';
      case 1: return 'Выберите удобный способ получения кода подтверждения.';
      case 2: return 'Мы отправили код на номер +992 987 *** 21. Введите его ниже.';
      case 3: return 'Придумайте сложный пароль, чтобы обезопасить ваш аккаунт.';
      default: return '';
    }
  }

  Widget _buildPhoneStep() {
    return TextField(
      keyboardType: TextInputType.phone,
      decoration: InputDecoration(
        hintText: 'Номер телефона',
        prefixIcon: Icon(Icons.phone_outlined, color: Color(0xFFBFBFBF)),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: Color(0xFFF0F0F0)),
        ),
      ),
    );
  }

  Widget _buildMethodStep() {
    return Column(
      children: [
        _buildMethodCard('SMS', 'Получить код по СМС', Icons.sms_outlined, true),
        SizedBox(height: 16),
        _buildMethodCard('WhatsApp', 'Получить код в WhatsApp', Icons.chat_outlined, false),
      ],
    );
  }

  Widget _buildMethodCard(String title, String sub, IconData icon, bool selected) {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: selected ? Color(0xFF007AFF) : Color(0xFFF0F0F0), width: 1.5),
        color: selected ? Color(0xFFF0F7FF) : Colors.white,
      ),
      child: Row(
        children: [
          Icon(icon, color: selected ? Color(0xFF007AFF) : Color(0xFF8C8C8C)),
          SizedBox(width: 16),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF262626))),
              Text(sub, style: TextStyle(fontSize: 12, color: Color(0xFF8C8C8C))),
            ],
          )
        ],
      ),
    );
  }

  Widget _buildOtpStep() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: List.generate(4, (index) => SizedBox(
        width: 64,
        child: TextField(
          controller: otpControllers[index],
          focusNode: otpFocusNodes[index],
          textAlign: TextAlign.center,
          keyboardType: TextInputType.number,
          maxLength: 1,
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          decoration: InputDecoration(
            counterText: "",
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: BorderSide(color: Color(0xFFF0F0F0)),
            ),
          ),
          onChanged: (value) {
            if (value.isNotEmpty && index < 3) otpFocusNodes[index + 1].requestFocus();
          },
        ),
      )),
    );
  }

  Widget _buildNewPasswordStep() {
    return Column(
      children: [
        TextField(
          obscureText: true,
          decoration: InputDecoration(
            hintText: 'Новый пароль',
            prefixIcon: Icon(Icons.lock_outline),
            enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide(color: Color(0xFFF0F0F0))),
          ),
        ),
        SizedBox(height: 16),
        TextField(
          obscureText: true,
          decoration: InputDecoration(
            hintText: 'Подтвердите пароль',
            prefixIcon: Icon(Icons.lock_outline),
            enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide(color: Color(0xFFF0F0F0))),
          ),
        ),
      ],
    );
  }
}