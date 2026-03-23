import 'package:flutter/material.dart';
import 'chat_screen.dart';

class ChatListScreen extends StatefulWidget {
  const ChatListScreen({super.key});

  @override
  State<ChatListScreen> createState() => _ChatListScreenState();
}

class _ChatListScreenState extends State<ChatListScreen> {
  bool _isBusinessMode = false;

  // Пример данных для чатов
  final List<Map<String, String>> _chats = [
    {'name': 'Пиццерия "Сочи"', 'lastMessage': 'Ваш заказ принят 🍕', 'time': '14:30'},
    {'name': 'Такси "Волна"', 'lastMessage': 'Машина приедет через 3 мин', 'time': '13:15'},
    {'name': 'Мария (Флорист)', 'lastMessage': 'Букет готов к выдаче 🌹', 'time': 'Вчера'},
    {'name': 'Иван (Друг)', 'lastMessage': 'Договорились на 18:00', 'time': 'Вчера'},
    {'name': 'Отель "Жемчужина"', 'lastMessage': 'Подтвердите бронь', 'time': 'Пн'},
  ];

  // Виджет карточки товара
  Widget _buildProductCard(String title, String price, String emoji) {
    return Container(
      width: 80,
      margin: const EdgeInsets.only(right: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.blue.withOpacity(0.3)),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(emoji, style: const TextStyle(fontSize: 24)),
          const SizedBox(height: 4),
          Text(
            title,
            style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w500),
            textAlign: TextAlign.center,
          ),
          Text(
            price,
            style: const TextStyle(fontSize: 10, color: Colors.blue, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 1,
        title: const Text(
          'Чаты',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        centerTitle: false,
        actions: [
          IconButton(
            icon: const Icon(Icons.search, color: Colors.blue),
            onPressed: () => debugPrint('🔍 Поиск'),
          ),
          IconButton(
            icon: const Icon(Icons.more_vert, color: Colors.blue),
            onPressed: () => debugPrint('⋮ Меню'),
          ),
        ],
      ),
      body: Column(
        children: [
          // Профиль пользователя / компании
          Container(
            padding: const EdgeInsets.all(16),
            color: Colors.blue.withOpacity(0.1),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 24,
                  backgroundColor: Colors.blue,
                  child: Icon(
                    _isBusinessMode ? Icons.business : Icons.person,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(width: 12),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      _isBusinessMode ? 'Моя Компания' : 'Иван',
                      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                    ),
                    Text(
                      _isBusinessMode ? 'Бизнес-аккаунт' : 'Онлайн',
                      style: TextStyle(
                        color: _isBusinessMode ? Colors.orange : Colors.green,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
                const Spacer(),
                TextButton.icon(
                  onPressed: () {
                    setState(() {
                      _isBusinessMode = !_isBusinessMode;
                    });
                    debugPrint('🔄 Режим: ${_isBusinessMode ? 'БИЗНЕС' : 'ПОЛЬЗОВАТЕЛЬ'}');
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          _isBusinessMode
                              ? '🏢 Бизнес-режим: добавьте товары в профиль'
                              : '👤 Обычный режим',
                        ),
                        duration: const Duration(seconds: 2),
                      ),
                    );
                  },
                  icon: Icon(
                    _isBusinessMode ? Icons.person_outline : Icons.business_center,
                    size: 16,
                  ),
                  label: Text(
                    _isBusinessMode ? 'Обычный режим' : 'Бизнес-режим',
                    style: const TextStyle(fontSize: 12),
                  ),
                ),
              ],
            ),
          ),

          // Галерея товаров (только в бизнес-режиме)
          if (_isBusinessMode)
            Container(
              height: 100,
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                children: [
                  _buildProductCard('🍕 Пицца', 'от 450 ₽', '🔥'),
                  _buildProductCard('🥗 Салат', 'от 290 ₽', '🌿'),
                  _buildProductCard('🍰 Торт', 'от 890 ₽', '🎂'),
                  _buildProductCard('☕ Кофе', 'от 150 ₽', '☕'),
                ],
              ),
            ),

          // Список чатов
          Expanded(
            child: ListView.builder(
              itemCount: _chats.length,
              itemBuilder: (context, index) {
                final chat = _chats[index];
                return ListTile(
                  leading: CircleAvatar(
                    backgroundColor: Colors.blue.shade100,
                    child: Text(
                      chat['name']![0],
                      style: const TextStyle(color: Colors.blue),
                    ),
                  ),
                  title: Text(
                    chat['name']!,
                    style: const TextStyle(fontWeight: FontWeight.w500),
                  ),
                  subtitle: Text(
                    chat['lastMessage']!,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  trailing: Text(
                    chat['time']!,
                    style: const TextStyle(color: Colors.grey, fontSize: 12),
                  ),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => ChatScreen(chatName: chat['name']!),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => debugPrint('➕ Новый чат'),
        backgroundColor: Colors.blue,
        child: const Icon(Icons.chat_bubble_outline, color: Colors.white),
      ),
    );
  }
}


