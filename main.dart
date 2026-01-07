import 'dart:async';
import 'logintelegram.dart';
import 'package:flutter/material.dart';


// 1. استخدام ValueNotifier للتحكم في حالة الثيم (فاتح/داكن)
ValueNotifier<ThemeMode> themeNotifier = ValueNotifier(ThemeMode.light);

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // 2. استخدام ValueListenableBuilder للاستماع لتغييرات الثيم
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: themeNotifier,
      builder: (_, currentMode, __) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Telegram Pro',
          themeMode: currentMode, // المود الحالي

          // إعدادات الثيم الفاتح
          theme: ThemeData(
            brightness: Brightness.light,
            primaryColor: const Color(0xFF2AABEE),
            scaffoldBackgroundColor: Colors.white,
            appBarTheme: const AppBarTheme(
              backgroundColor: Color(0xFF50A7EA),
              iconTheme: IconThemeData(color: Colors.white),
              titleTextStyle: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
            ),
          ),

          // إعدادات الثيم الداكن
          darkTheme: ThemeData(
            brightness: Brightness.dark,
            scaffoldBackgroundColor: const Color(0xFF1D2733),
            appBarTheme: const AppBarTheme(
              backgroundColor: Color(0xFF24303F),
              iconTheme: IconThemeData(color: Colors.white),
              titleTextStyle: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
            ),
            drawerTheme: const DrawerThemeData(backgroundColor: Color(0xFF1D2733)),
          ),

          home: const SplashScreen(),
        );
      },
    );
  }
}

// -----------------------------------------------------
// Splash Screen
// -----------------------------------------------------
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    )..forward();

    _scaleAnimation = CurvedAnimation(parent: _controller, curve: Curves.elasticOut);

    Timer(const Duration(seconds: 3), () {
      if (mounted) {
        Navigator.pushReplacement(
          context,
          PageRouteBuilder(
            transitionDuration: const Duration(milliseconds: 600),
            pageBuilder: (_, __, ___) => const TelegramLoginPage(),
            transitionsBuilder: (_, animation, __, child) => FadeTransition(opacity: animation, child: child),
          ),
        );
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1D2733),
      body: Center(
        child: ScaleTransition(
          scale: _scaleAnimation,
          child: Container(
            width: 120,
            height: 120,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              gradient: LinearGradient(
                colors: [Color(0xFF50A7EA), Color(0xFF2E91D8)],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
            child: const Icon(Icons.send, size: 60, color: Colors.white),
          ),
        ),
      ),
    );
  }
}

// -----------------------------------------------------
// Home Page
// -----------------------------------------------------
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('تيليجرام'),
          actions: [
            IconButton(onPressed: () {}, icon: const Icon(Icons.search)),
          ],
        ),
        drawer: const TelegramDrawer(),
        body: ListView.separated(
          itemCount: 10,
          separatorBuilder: (context, index) => const Divider(height: 1, indent: 80,),
          itemBuilder: (context, index) => ListTile(
            leading: CircleAvatar(
              radius: 28,
              backgroundColor: Colors.blue,
              child: Text("${index + 1}"),
            ),
            title: Text('جهة اتصال ${index + 1}', style: const TextStyle(fontWeight: FontWeight.bold)),
            subtitle: const Text('رسالة تجريبية تظهر هنا...'),
            trailing: const Text('12:00 م', style: TextStyle(fontSize: 12, color: Colors.grey)),
          ),
        ),
      ),
    );
  }
}

// -----------------------------------------------------
// Drawer مع زر تبديل الثيم
// -----------------------------------------------------
class TelegramDrawer extends StatelessWidget {
  const TelegramDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    bool isDark = Theme.of(context).brightness == Brightness.dark;

    return Drawer(
      child: Column(
        children: [
          _buildHeader(context, isDark),
          Expanded(
            child: ListView(
              padding: EdgeInsets.zero,
              children: [
                _drawerItem(Icons.group_outlined, 'مجموعة جديدة'),
                _drawerItem(Icons.person_outline, 'جهات الاتصال'),
                _drawerItem(Icons.call_outlined, 'المكالمات'),
                _drawerItem(Icons.bookmark_border, 'الرسائل المحفوظة'),
                _drawerItem(Icons.settings_outlined, 'الإعدادات'),
                const Divider(),
                _drawerItem(Icons.person_add_alt, 'دعوة الأصدقاء'),
                _drawerItem(Icons.help_outline, 'ميزات تيليجرام'),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader(BuildContext context, bool isDark) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.only(top: 50, right: 16, left: 16, bottom: 16),
      color: isDark ? const Color(0xFF24303F) : const Color(0xFF50A7EA),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const CircleAvatar(
                radius: 32,
                backgroundImage: AssetImage('images/R.jpeg'),
              ),
              // زر تبديل الوضع (Dark Mode Toggle)
              IconButton(
                onPressed: () {
                  themeNotifier.value = isDark ? ThemeMode.light : ThemeMode.dark;
                },
                icon: Icon(
                  isDark ? Icons.wb_sunny_rounded : Icons.nightlight_round,
                  color: Colors.white,
                ),
              ),
            ],
          ),
          const SizedBox(height: 15),
          const Text(
            'zizo  ',
            style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const Text(
            '+967 77825410',
            style: TextStyle(color: Colors.white70, fontSize: 14),
          ),
        ],
      ),
    );
  }

  Widget _drawerItem(IconData icon, String title) {
    return ListTile(
      leading: Icon(icon, color: Colors.grey[600]),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.w500)),
      onTap: () {},
    );
  }
}