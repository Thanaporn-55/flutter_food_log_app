import 'package:flutter/material.dart';
import 'dart:async';
import 'package:flutter_food_log_app/views/show_all_food_ui.dart';

class SplashScreenUi extends StatefulWidget {
  const SplashScreenUi({super.key});

  @override
  State<SplashScreenUi> createState() => _SplashScreenUiState();
}

class _SplashScreenUiState extends State<SplashScreenUi> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 3), () {
      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const ShowAllFoodUi()),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final double screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          // --- [1] ปรับพื้นหลังให้ดูมีมิติด้วยการไล่เฉดสีแบบซับซ้อนขึ้น ---
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xffFFFDE7), // สีครีมสว่าง
              Color(0xffFFF8E1), // สีครีมเดิม
              Color(0xffFFECB3), // สีเหลืองทองนวล
            ],
          ),
        ),
        child: Stack(
          alignment: Alignment.center,
          children: [
            // เพิ่มวงกลมจางๆ เป็นพื้นหลังเพื่อให้ดูไม่เรียบ
            Positioned(
              top: -100,
              right: -100,
              child: Container(
                width: 300,
                height: 300,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white.withValues(alpha: 0.3),
                ),
              ),
            ),

            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // --- [2] ส่วนโลโก้ที่ปรับให้น่าสนใจขึ้น ---
                LayoutBuilder(
                  builder: (context, constraints) {
                    double logoSize = screenHeight * 0.28;
                    if (logoSize > 250) logoSize = 250;

                    return TweenAnimationBuilder(
                      duration: const Duration(milliseconds: 1500),
                      tween: Tween<double>(begin: 0.0, end: 1.0),
                      curve: Curves.elasticOut,
                      builder: (context, double value, child) {
                        return Transform.scale(
                          scale: value,
                          child: child,
                        );
                      },
                      child: Container(
                        padding: const EdgeInsets.all(8), // ขอบนอกสุด
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: const LinearGradient(
                            colors: [Color(0xff4CAF50), Color(0xff81C784)],
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.15),
                              blurRadius: 30,
                              spreadRadius: 2,
                              offset: const Offset(0, 15),
                            ),
                          ],
                        ),
                        child: Container(
                          padding: const EdgeInsets.all(10), // พื้นขาวข้างใน
                          decoration: const BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(100),
                            child: Image.asset(
                              'assets/images/logo.png',
                              width: logoSize,
                              height: logoSize,
                              fit: BoxFit.contain,
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),

                const SizedBox(height: 40),

                // --- [3] ชื่อแอปพร้อมเงาที่คมชัดขึ้น ---
                Text(
                  'ช้อนชามอารามEat',
                  style: TextStyle(
                    fontSize: 34,
                    fontWeight: FontWeight.bold,
                    color:
                        const Color(0xff2E7D32), // เปลี่ยนเป็นเขียวเข้มให้เด่น
                    letterSpacing: 1.5,
                    shadows: [
                      Shadow(
                        color: Colors.black.withValues(alpha: 0.1),
                        offset: const Offset(3, 3),
                        blurRadius: 5,
                      ),
                    ],
                  ),
                ),

                SizedBox(height: screenHeight * 0.1),

                // ตัวโหลดที่ดูเข้ากับธีม
                const CircularProgressIndicator(
                  valueColor: AlwaysStoppedAnimation<Color>(Color(0xff4CAF50)),
                  strokeWidth: 4,
                ),

                const SizedBox(height: 25),

                Text(
                  'Loading your healthy meals...',
                  style: TextStyle(
                    color: const Color(0xff4CAF50).withValues(alpha: 0.7),
                    fontWeight: FontWeight.w600,
                    letterSpacing: 0.8,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
