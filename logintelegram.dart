import 'package:flutter/material.dart';
import '';
import 'main.dart';
import 'package:flutter/material.dart';

class TelegramLoginPage extends StatefulWidget {
  const TelegramLoginPage({super.key});

  @override
  State<TelegramLoginPage> createState() => _TelegramLoginPageState();
}

class _TelegramLoginPageState extends State<TelegramLoginPage> {
  // متغيرات لتخزين الدولة المختارة
  String selectedCountry = "اليمن";
  String countryCode = "+967";

  @override
  Widget build(BuildContext context) {
    bool isDark = Theme.of(context).brightness == Brightness.dark;
    Color primaryColor = const Color(0xFF2AABEE);

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: isDark ? const Color(0xFF1D2733) : Colors.white,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          title: Text(
            'تسجيل الدخول',
            style: TextStyle(color: isDark ? Colors.white : Colors.black, fontSize: 18),
          ),
          actions: [
            // أيقونة "صح" للانتقال (ستايل أندرويد القديم) أو زر استمرار
            IconButton(
              onPressed: _navigateToHome,
              icon: Icon(Icons.check, color: primaryColor, size: 28),
            )
          ],
        ),
        body: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 10),
              const Center(
                child: Text(
                  'رقم الهاتف',
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                ),
              ),
              const SizedBox(height: 15),
              const Center(
                child: Text(
                  'يرجى تأكيد رمز الدولة الخاص بك\nوإدخال رقم هاتفك.',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.grey, fontSize: 15, height: 1.5),
                ),
              ),
              const SizedBox(height: 40),

              // --- خانة اختيار الدولة ---
              InkWell(
                onTap: () {
                  // هنا يمكنك إضافة قائمة لاختيار الدول لاحقاً
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  decoration: BoxDecoration(
                    border: Border(bottom: BorderSide(color: isDark ? Colors.white24 : Colors.black12, width: 1)),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(selectedCountry, style: const TextStyle(fontSize: 17)),
                      const Icon(Icons.arrow_forward_ios, size: 14, color: Colors.grey),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 15),

              // --- خانة الرمز والرقم ---
              Row(
                children: [
                  // خانة مفتاح الدولة
                  Container(
                    width: 80,
                    decoration: BoxDecoration(
                      border: Border(bottom: BorderSide(color: primaryColor, width: 2)),
                    ),
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    child: Text(
                      countryCode,
                      textAlign: TextAlign.center,
                      style: const TextStyle(fontSize: 18),
                    ),
                  ),
                  const SizedBox(width: 20),
                  // خانة رقم الهاتف
                  Expanded(
                    child: TextField(
                      keyboardType: TextInputType.phone,
                      autofocus: true,
                      style: const TextStyle(fontSize: 18, letterSpacing: 2),
                      decoration: InputDecoration(
                        hintText: '--- --- ---',
                        hintStyle: TextStyle(color: Colors.grey.withOpacity(0.5)),
                        enabledBorder: UnderlineInputBorder(borderSide: BorderSide(color: isDark ? Colors.white24 : Colors.black12)),
                        focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: primaryColor, width: 2)),
                      ),
                    ),
                  ),
                ],
              ),

              const Spacer(),

              // زر الاستمرار (الزر العائم الدائري الشهير في تيليجرام)
              Align(
                alignment: Alignment.centerLeft,
                child: FloatingActionButton(
                  onPressed: _navigateToHome,
                  backgroundColor: primaryColor,
                  child: const Icon(Icons.arrow_forward, color: Colors.white),
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  // دالة الانتقال
  void _navigateToHome() {
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (context) => const HomePage()),
          (route) => false,
    );
  }
}