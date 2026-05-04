import 'package:flutter_food_log_app/models/food.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseService {
  // สร้างอินสแตนซ์ของ Supabase Client
  final supabase = Supabase.instance.client;

  // 1. ดึงข้อมูลทั้งหมด (Read)
  Future<List<Food>> getAllFood() async {
    try {
      final response = await supabase
          .from('tbfor_food')
          .select()
          .order('foodDate', ascending: false); // เรียงจากวันที่ล่าสุดลงไป

      // แปลงข้อมูล List<Map> ให้เป็น List<Food>
      return (response as List).map((data) => Food.fromJson(data)).toList();
    } catch (e) {
      print('Error fetching food: $e');
      return [];
    }
  }

  // 2. เพิ่มข้อมูลใหม่ (Create)
  Future<void> insertFood(Food food) async {
    try {
      // ใช้ toJson() เพื่อแปลง Object เป็น Map ก่อนส่งไป Supabase
      // หมายเหตุ: ไม่ต้องส่ง 'id' ไป เพราะ Supabase จะสร้าง UUID ให้เองอัตโนมัติ
      await supabase.from('tbfor_food').insert(food.toJson());
    } catch (e) {
      print('Error inserting food: $e');
      rethrow; // ส่ง Error ต่อไปเพื่อให้หน้า UI จัดการแสดงแจ้งเตือน
    }
  }

  // 3. แก้ไขข้อมูล (Update) - สำหรับหน้าที่ 3
  Future<void> updateFood(Food food) async {
    try {
      if (food.id == null) return; // ป้องกันกรณีไม่มี ID

      await supabase
          .from('tbfor_food')
          .update(food.toJson())
          .eq('id', food.id!); // อ้างอิงแถวที่จะแก้ด้วย ID (UUID)
    } catch (e) {
      print('Error updating food: $e');
      rethrow;
    }
  }

  // 4. ลบข้อมูล (Delete) - สำหรับหน้าที่ 3
  Future<void> deleteFood(String id) async {
    try {
      // เปลี่ยนจาก int เป็น String เพราะในภาพตารางของคุณ ID เป็น uuid
      await supabase.from('tbfor_food').delete().eq('id', id);
    } catch (e) {
      print('Error deleting food: $e');
      rethrow;
    }
  }
}
