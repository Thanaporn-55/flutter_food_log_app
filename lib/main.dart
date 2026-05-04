import 'package:flutter/material.dart';
import 'package:flutter_food_log_app/views/splash_screen_ui.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

// ---------------------------------------------------------
void main() async {
  // ตรวจสอบการผูกกับ Engine ของ Flutter ให้เรียบร้อยก่อนเริ่มงาน
  WidgetsFlutterBinding.ensureInitialized();

  // ตั้งค่าการเชื่อมต่อกับ Supabase ด้วยข้อมูลใหม่ของคุณ
  await Supabase.initialize(
    url: 'https://atzcvsmdporezvukhbsk.supabase.co',
    anonKey:
        'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImF0emN2c21kcG9yZXp2dWtoYnNrIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NzQwMTAxMDIsImV4cCI6MjA4OTU4NjEwMn0.qLiqRqKEw4SDU_y48Os70MemDmfSLPzeaieSMAw755I',
  );

  runApp(
    const FlutterFoodLogApp(),
  );
}

// ---------------------------------------------------------
class FlutterFoodLogApp extends StatefulWidget {
  const FlutterFoodLogApp({super.key});

  @override
  State<FlutterFoodLogApp> createState() => _FlutterFoodLogAppState();
}

class _FlutterFoodLogAppState extends State<FlutterFoodLogApp> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'EatFoodList Log',

      // เริ่มต้นที่หน้า SplashScreen ที่เราทำ Responsive ไว้
      home: const SplashScreenUi(),

      // การตั้งค่าธีมหลักของแอป
      theme: ThemeData(
        useMaterial3: true, // เปิดใช้ Material 3 เพื่อความทันสมัย
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xff4CAF50), // ใช้สีเขียวสุขภาพดีเป็นสีตั้งต้น
        ),
        // ใช้ฟอนต์ Prompt ทั้งแอปเพื่อให้อ่านภาษาไทยได้สวยงาม
        textTheme: GoogleFonts.promptTextTheme(
          Theme.of(context).textTheme,
        ),
      ),
    );
  }
}
