import 'package:flutter/material.dart';

class ContactsScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFEAF2FF),
      appBar: AppBar(
        backgroundColor: Color(0xFFEAF2FF),
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios_new, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text('Контакты', style: TextStyle(color: Color(0xFF1F1F1F), fontWeight: FontWeight.bold)),
        actions: [
          IconButton(icon: Icon(Icons.add_circle_outline, color: Color(0xFF007AFF)), onPressed: () {}),
        ],
      ),
      body: Column(
        children: [
          // Поиск и Фильтр
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Row(
              children: [
                Expanded(
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 12),
                    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
                    child: TextField(
                      decoration: InputDecoration(
                        icon: Icon(Icons.search, color: Colors.grey),
                        hintText: 'Поиск контактов...',
                        border: InputBorder.none,
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 12),
                Container(
                  padding: EdgeInsets.all(12),
                  decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
                  child: Icon(Icons.tune, color: Color(0xFF007AFF), size: 24),
                ),
              ],
            ),
          ),

          // Категории (Табы)
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Row(
              children: [
                _buildTab('Все', true),
                _buildTab('Клиенты', false),
                _buildTab('Поставщики', false),
                _buildTab('Сотрудники', false),
              ],
            ),
          ),

          // Список контактов
          Expanded(
            child: Container(
              margin: EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
              ),
              child: ListView.separated(
                padding: EdgeInsets.all(16),
                itemCount: 10,
                separatorBuilder: (context, index) => Divider(color: Color(0xFFF0F0F0), indent: 60),
                itemBuilder: (context, index) => _buildContactItem(),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTab(String label, bool active) {
    return Container(
      margin: EdgeInsets.only(right: 8),
      padding: EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      decoration: BoxDecoration(
        color: active ? Color(0xFF007AFF) : Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label,
        style: TextStyle(color: active ? Colors.white : Color(0xFF8C8C8C), fontWeight: FontWeight.w500),
      ),
    );
  }

  Widget _buildContactItem() {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          CircleAvatar(
            radius: 22,
            backgroundColor: Color(0xFFDCEFFF),
            child: Text('УС', style: TextStyle(color: Color(0xFF007AFF), fontWeight: FontWeight.bold)),
          ),
          SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Усмонов Сухроб', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 15)),
                Text('+992 987 65 43 21', style: TextStyle(color: Colors.grey, fontSize: 13)),
              ],
            ),
          ),
          Icon(Icons.chevron_right, color: Colors.grey),
        ],
      ),
    );
  }
}