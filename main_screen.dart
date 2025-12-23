import 'package:flutter/material.dart';

class MainScreen extends StatefulWidget {
  @override
  _MainScreenState createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0;

  String selectedLocation = 'Все локации';
  String selectedPeriod = 'Сегодня';
  String activeContactTab = 'Клиенты';

  // Данные с фото (взгляд прямо)
  final List<Map<String, dynamic>> debts = [
    {
      'name': 'Шукрона Сомон-Бозор',
      'phone': '+992987654321',
      'amount': 1295.0,
      'date': '18.09.2025',
      'initial': 'ШС',
      'photo': 'https://images.unsplash.com/photo-1494790108377-be9c29b29330?w=150' // Красивое фото (прямо)
    },
    {
      'name': 'Farrukh Tolibi',
      'phone': '+992987097970',
      'amount': 52700.0,
      'date': '18.09.2025',
      'initial': 'FT',
      'photo': 'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=150' // Красивое фото (прямо)
    },
    {
      'name': 'Фаридун Исроилoв',
      'phone': '+992989081065',
      'amount': 5690.0,
      'date': '17.09.2025',
      'initial': 'ФИ',
      'photo': 'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?w=150' // Красивое фото (прямо)
    },
  ];

  final List<Map<String, String>> clients = [
    {'name': 'Усмонов Сухроб', 'phone': '+992 987 65 43 21', 'initial': 'УС'},
    {'name': 'Алиев Джамшед', 'phone': '+992 900 11 22 33', 'initial': 'АД'},
  ];

  final List<Map<String, String>> suppliers = [
    {'name': 'ООО "Продукты"', 'phone': '+992 888 77 66 55', 'initial': 'П'},
    {'name': 'Бахор-Трейд', 'phone': '+992 444 55 66 77', 'initial': 'БТ'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFEAF2FF),
      body: IndexedStack(
        index: _selectedIndex,
        children: [
          _buildHomeContent(),
          _buildContactsContent(),
          Center(child: Text("Раздел POS")),
          Center(child: Text("Раздел Продукты")),
          Center(child: Text("Раздел Продажи")),
        ],
      ),
      bottomNavigationBar: _buildBottomNav(),
    );
  }

  // --- ГЛАВНАЯ ---
  Widget _buildHomeContent() {
    return SafeArea(
      child: Column(
        children: [
          _buildHeader(),
          _buildMainFilters(),
          SizedBox(height: 20),
          _buildStatsRow(),
          SizedBox(height: 24),
          _buildDebtsList(),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: EdgeInsets.all(16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          CircleAvatar(
            radius: 24,
            backgroundImage: NetworkImage('https://images.unsplash.com/photo-1544005313-94ddf0286df2?w=150'), // Главное фото профиля
          ),
          Container(
            padding: EdgeInsets.all(10),
            decoration: BoxDecoration(color: Colors.white, shape: BoxShape.circle),
            child: Icon(Icons.notifications_none_outlined, size: 24),
          ),
        ],
      ),
    );
  }

  Widget _buildMainFilters() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          Expanded(child: _buildFilterItem(selectedLocation, Icons.location_on_outlined)),
          SizedBox(width: 12),
          Expanded(child: _buildFilterItem(selectedPeriod, Icons.calendar_today_outlined)),
        ],
      ),
    );
  }

  Widget _buildFilterItem(String text, IconData icon) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
      child: Row(
        children: [
          Icon(icon, size: 18, color: Color(0xFF8C8C8C)),
          SizedBox(width: 8),
          Expanded(child: Text(text, style: TextStyle(fontSize: 14), overflow: TextOverflow.ellipsis)),
          Icon(Icons.keyboard_arrow_down, size: 18, color: Color(0xFF8C8C8C)),
        ],
      ),
    );
  }

  Widget _buildStatsRow() {
    return Container(
      height: 110,
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.symmetric(horizontal: 16),
        children: [
          _statCard('Покупки', '12 295,00', Icons.file_download_outlined),
          _statCard('Продажи', '137 795,00', Icons.file_upload_outlined),
          _statCard('Расходы', '7 810,00', Icons.remove_circle_outline),
        ],
      ),
    );
  }

  Widget _statCard(String title, String amount, IconData icon) {
    return Container(
      width: 165,
      margin: EdgeInsets.only(right: 12),
      decoration: BoxDecoration(
        color: Color(0xFF1677FF),
        borderRadius: BorderRadius.circular(16),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: Stack(
          children: [
            Positioned(
              right: -10,
              bottom: -15,
              child: Opacity(
                opacity: 0.15,
                child: Icon(icon, size: 100, color: Colors.white),
              ),
            ),
            Padding(
              padding: EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Icon(icon, color: Colors.white, size: 20),
                      SizedBox(width: 8),
                      Text(title, style: TextStyle(color: Colors.white, fontSize: 15, fontWeight: FontWeight.w500)),
                    ],
                  ),
                  Text('$amount смн', style: TextStyle(color: Colors.white, fontSize: 17, fontWeight: FontWeight.bold)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDebtsList() {
    return Expanded(
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.symmetric(horizontal: 16),
        decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(24))
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
                padding: EdgeInsets.symmetric(vertical: 20),
                child: Text('Долги от продаж', style: TextStyle(color: Color(0xFF8C8C8C), fontSize: 14))
            ),
            Expanded(
              child: ListView.separated(
                itemCount: debts.length,
                separatorBuilder: (context, index) => Divider(color: Color(0xFFF5F5F5), indent: 56),
                itemBuilder: (context, index) {
                  var d = debts[index];
                  return ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: CircleAvatar(
                      backgroundColor: Color(0xFFDCEFFF),
                      backgroundImage: d['photo'] != null ? NetworkImage(d['photo']) : null,
                      child: d['photo'] == null
                          ? Text(d['initial'], style: TextStyle(color: Color(0xFF1677FF)))
                          : null,
                    ),
                    title: Text(d['name'], style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                    subtitle: Text(d['phone'], style: TextStyle(fontSize: 12)),
                    trailing: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(d['date'], style: TextStyle(fontSize: 10, color: Colors.grey)),
                        Text('- ${d['amount']} смн', style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold)),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  // --- КОНТАКТЫ (Полный функционал) ---
  Widget _buildContactsContent() {
    List<Map<String, String>> currentList = activeContactTab == 'Клиенты' ? clients : suppliers;
    return SafeArea(
      child: Column(
        children: [
          Padding(
            padding: EdgeInsets.all(16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Контакты', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Color(0xFF1F1F1F))),
                Icon(Icons.add_circle_outline, color: Color(0xFF1677FF), size: 28),
              ],
            ),
          ),
          _buildSearchField(),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Row(
              children: [
                _buildContactTabButton('Клиенты'),
                SizedBox(width: 12),
                _buildContactTabButton('Поставщики'),
              ],
            ),
          ),
          Expanded(
            child: Container(
              margin: EdgeInsets.only(top: 16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
              ),
              child: ListView.separated(
                padding: EdgeInsets.all(16),
                itemCount: currentList.length,
                separatorBuilder: (context, index) => Divider(color: Color(0xFFF5F5F5), indent: 56),
                itemBuilder: (context, index) {
                  var item = currentList[index];
                  return ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: CircleAvatar(
                      backgroundColor: Color(0xFFDCEFFF),
                      child: Text(item['initial']!, style: TextStyle(color: Color(0xFF1677FF), fontWeight: FontWeight.bold)),
                    ),
                    title: Text(item['name']!, style: TextStyle(fontWeight: FontWeight.w600)),
                    subtitle: Text(item['phone']!),
                    trailing: Icon(Icons.chevron_right, color: Color(0xFFBFBFBF)),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchField() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 12),
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
        child: TextField(
          decoration: InputDecoration(
              icon: Icon(Icons.search, color: Colors.grey),
              hintText: 'Поиск по имени или номеру',
              border: InputBorder.none
          ),
        ),
      ),
    );
  }

  Widget _buildContactTabButton(String label) {
    bool isActive = activeContactTab == label;
    return GestureDetector(
      onTap: () => setState(() => activeContactTab = label),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        decoration: BoxDecoration(
          color: isActive ? Color(0xFF1677FF) : Colors.white,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
            label,
            style: TextStyle(color: isActive ? Colors.white : Color(0xFF8C8C8C), fontWeight: FontWeight.bold)
        ),
      ),
    );
  }

  // --- НАВИГАЦИЯ ---
  Widget _buildBottomNav() {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 12, horizontal: 8),
      decoration: BoxDecoration(color: Colors.white, boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 10)]),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _navItem(0, Icons.home_filled, 'Главная'),
          _navItem(1, Icons.contacts_outlined, 'Контакты'),
          _navItem(2, Icons.grid_view_rounded, 'POS'),
          _navItem(3, Icons.inventory_2_outlined, 'Продукты'),
          _navItem(4, Icons.layers_outlined, 'Продажи'),
        ],
      ),
    );
  }

  Widget _navItem(int index, IconData icon, String label) {
    bool isSelected = _selectedIndex == index;
    return GestureDetector(
      onTap: () => setState(() => _selectedIndex = index),
      child: AnimatedContainer(
        duration: Duration(milliseconds: 200),
        padding: EdgeInsets.symmetric(horizontal: isSelected ? 12 : 8, vertical: 8),
        decoration: BoxDecoration(
            color: isSelected ? Color(0xFFEAF2FF) : Colors.transparent,
            borderRadius: BorderRadius.circular(20)
        ),
        child: Row(
          children: [
            Icon(icon, color: isSelected ? Color(0xFF1677FF) : Color(0xFF8C8C8C), size: 24),
            if (isSelected) SizedBox(width: 6),
            if (isSelected) Text(label, style: TextStyle(color: Color(0xFF1677FF), fontWeight: FontWeight.w600, fontSize: 12)),
          ],
        ),
      ),
    );
  }
}