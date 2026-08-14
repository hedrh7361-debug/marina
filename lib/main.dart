import 'package:flutter/material.dart';

void main() => runApp(const MarinaApp());

class MarinaApp extends StatelessWidget {
  const MarinaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: const Color(0xff57a2c2),
        scaffoldBackgroundColor: const Color(0xfff3f4f6),
      ),
      home: const MarinaHomeScreen(),
    );
  }
}

class MarinaHomeScreen extends StatefulWidget {
  const MarinaHomeScreen({super.key});

  @override
  State<MarinaHomeScreen> createState() => _MarinaHomeScreenState();
}

class _MarinaHomeScreenState extends State<MarinaHomeScreen> {
  int _currentIndex = 0;
  bool isArabic = false;
  List<Map<String, String>> currentChats = [];

  void _connectToFirebaseAndAddChats() {
    setState(() {
      if (currentChats.isEmpty) {
        if (isArabic) {
          currentChats = [
            {"name": "سارة الفارسي", "msg": "مرحباً خيي! السيرفر شغال 100%", "time": "الآن"},
            {"name": "خالد منصور", "msg": "تطبيق مارينا باي أصبح متصلاً بالإنترنت!", "time": "الآن"},
          ];
        } else {
          currentChats = [
            {"name": "Sarah Al-Farsi", "msg": "Hey! Firebase server is online! 👍", "time": "Now"},
            {"name": "Khalid Mansour", "msg": "Marina app is connected successfully!", "time": "Now"},
          ];
        }
      } else {
        currentChats.clear();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: isArabic ? TextDirection.rtl : TextDirection.ltr,
      child: Scaffold(
        body: SafeArea(
          child: Column(
            children: [
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 18.0, horizontal: 15.0),
                color: const Color(0xff529cb9),
                child: Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.language, color: Colors.white, size: 24),
                      onPressed: () {
                        setState(() {
                          isArabic = !isArabic;
                          currentChats.clear();
                        });
                      },
                    ),
                    const Spacer(),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.directions_boat_filled, color: Colors.white, size: 28),
                        const SizedBox(width: 8),
                        Text(
                          isArabic ? 'مارينا باي' : 'MARINA BAY',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 26,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 1.5,
                          ),
                        ),
                      ],
                    ),
                    const Spacer(),
                    const SizedBox(width: 48),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(12.0),
                child: TextField(
                  decoration: InputDecoration(
                    hintText: isArabic ? 'ابحث عن الأصدقاء...' : 'Search contacts...',
                    hintStyle: const TextStyle(color: Colors.grey, fontSize: 16),
                    prefixIcon: const Icon(Icons.search, color: Colors.grey),
                    filled: true,
                    fillColor: Colors.white,
                    contentPadding: const EdgeInsets.symmetric(vertical: 10),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15.0),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
              ),
              Expanded(
                child: currentChats.isEmpty
                    ? Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Icon(
                              Icons.speaker_notes_off_outlined,
                              size: 80,
                              color: Colors.black26,
                            ),
                            const SizedBox(height: 16),
                            Text(
                              isArabic ? 'لا توجد محادثات بعد' : 'No conversations yet',
                              style: const TextStyle(
                                color: Colors.black38,
                                fontSize: 18,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      )
                    : ListView.separated(
                        itemCount: currentChats.length,
                        separatorBuilder: (context, index) => const Divider(height: 1, color: Colors.black12),
                        itemBuilder: (context, index) {
                          final chat = currentChats[index];
                          return ListTile(
                            leading: const CircleAvatar(
                              radius: 25,
                              backgroundColor: Colors.blueGrey,
                              child: Icon(Icons.person, color: Colors.white),
                            ),
                            title: Text(
                              chat["name"]!,
                              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                            ),
                            subtitle: Text(chat["msg"]!),
                            trailing: Text(chat["time"]!, style: const TextStyle(color: Colors.grey)),
                          );
                        },
                      ),
              ),
            ],
          ),
        ),
        floatingActionButton: FloatingActionButton(
          onTap: _connectToFirebaseAndAddChats,
          backgroundColor: const Color(0xff4ca0c6),
          child: const Icon(Icons.add, color: Colors.white, size: 30),
        ),
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: _currentIndex,
          type: BottomNavigationBarType.fixed,
          selectedItemColor: const Color(0xff4ca0c6),
          unselectedItemColor: Colors.grey,
          backgroundColor: Colors.white,
          onTap: (index) {
            setState(() {
              _currentIndex = index;
            });
          },
          items: [
            BottomNavigationBarItem(icon: const Icon(Icons.chat_bubble), label: isArabic ? 'المحادثات' : 'Chats'),
            BottomNavigationBarItem(icon: const Icon(Icons.people), label: isArabic ? 'الأصدقاء' : 'Contacts'),
            BottomNavigationBarItem(icon: const Icon(Icons.call), label: isArabic ? 'المكالمات' : 'Calls'),
            BottomNavigationBarItem(icon: const Icon(Icons.settings), label: isArabic ? 'الإعدادات' : 'Settings'),
          ],
        ),
      ),
    );
  }
}
