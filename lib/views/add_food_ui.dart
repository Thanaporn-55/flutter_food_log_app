import 'package:flutter/material.dart';
import 'package:flutter_food_log_app/models/food.dart';
import 'package:flutter_food_log_app/services/supabase_service.dart';
import 'package:intl/intl.dart';

class AddFoodUi extends StatefulWidget {
  const AddFoodUi({super.key});

  @override
  State<AddFoodUi> createState() => _AddFoodUiState();
}

class _AddFoodUiState extends State<AddFoodUi> {
  // --- [ดึงมาจากอาจารย์] ตัวควบคุม TextField และตัวแปรเก็บข้อมูล ---
  TextEditingController foodNameCtrl = TextEditingController();
  TextEditingController foodPriceCtrl = TextEditingController();
  TextEditingController foodPersonCtrl = TextEditingController();
  TextEditingController foodDateCtrl = TextEditingController();

  String foodMeal = 'เช้า';
  DateTime? foodDate;

  // เมธอดเลือกวันที่ตามแบบอาจารย์
  Future<void> pickDate() async {
    DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
    );

    if (picked != null) {
      setState(() {
        foodDate = picked;
        foodDateCtrl.text = DateFormat('yyyy-MM-dd').format(picked);
      });
    }
  }

  // เมธอดบันทึกข้อมูลตามแบบอาจารย์
  void saveFood() async {
    if (foodNameCtrl.text.isEmpty ||
        foodPriceCtrl.text.isEmpty ||
        foodPersonCtrl.text.isEmpty ||
        foodDateCtrl.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
            content: Text('กรุณากรอกข้อมูลให้ครบ'),
            backgroundColor: Colors.red),
      );
      return;
    }

    Food food = Food(
      foodName: foodNameCtrl.text,
      foodMeal: foodMeal,
      foodPrice: double.parse(foodPriceCtrl.text),
      foodPerson: int.parse(foodPersonCtrl.text),
      foodDate: foodDate!.toIso8601String(),
    );

    final service = SupabaseService();
    await service.insertFood(food);

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
            content: Text('บันทึกข้อมูลเรียบร้อยแล้ว'),
            backgroundColor: Colors.green),
      );
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffFFF8E1), // พื้นหลังสีครีมพาสเทลของคุณ
      appBar: AppBar(
        backgroundColor: const Color(0xff4CAF50), // สีเขียวตามที่คุณเลือก
        title: const Text(
          'เพิ่มรายการอาหารที่ชอบ',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 30),
          child: Column(
            children: [
              // --- [จุดที่คุณต้องการ] ส่วนแสดง Emoji แทนรูปภาพ ---
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  Text('🍗', style: TextStyle(fontSize: 45)),
                  SizedBox(width: 15),
                  Text('🍜', style: TextStyle(fontSize: 45)),
                  SizedBox(width: 15),
                  Text('🍨', style: TextStyle(fontSize: 45)),
                ],
              ),
              const SizedBox(height: 25),

              // ฟอร์มกรอกข้อมูล (จัดระเบียบตามสไตล์เดิมของคุณ)
              _buildInputLabel('กินอะไร'),
              _buildTextField(
                  foodNameCtrl, 'เช่น KFC, Pizza', Icons.restaurant),

              const SizedBox(height: 20),
              _buildInputLabel('กินมื้อไหน'),
              const SizedBox(height: 10),
              _buildMealSelector(), // ส่วนเลือกมื้ออาหารแบบปุ่ม

              const SizedBox(height: 20),
              _buildInputLabel('กินไปเท่าไหร่ (บาท)'),
              _buildTextField(foodPriceCtrl, 'เช่น 299.50', Icons.attach_money,
                  isNumber: true),

              const SizedBox(height: 20),
              _buildInputLabel('กินกันกี่คน'),
              _buildTextField(foodPersonCtrl, 'เช่น 3', Icons.people,
                  isNumber: true),

              const SizedBox(height: 20),
              _buildInputLabel('กินไปวันไหน'),
              _buildDateField(),

              const SizedBox(height: 40),

              // --- [จุดที่คุณต้องการ] ปุ่มบันทึก และ ปุ่มยกเลิก ---
              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  onPressed: saveFood,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xff4CAF50),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15)),
                  ),
                  child: const Text('บันทึกรายการอาหาร',
                      style: TextStyle(
                          fontSize: 18,
                          color: Colors.white,
                          fontWeight: FontWeight.bold)),
                ),
              ),
              const SizedBox(height: 15),
              SizedBox(
                width: double.infinity,
                height: 55,
                child: OutlinedButton(
                  onPressed: () {
                    // เคลียร์ข้อมูลตามแบบอาจารย์
                    setState(() {
                      foodNameCtrl.clear();
                      foodPriceCtrl.clear();
                      foodPersonCtrl.clear();
                      foodDateCtrl.clear();
                      foodMeal = 'เช้า';
                      foodDate = null;
                    });
                  },
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(color: Colors.red),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15)),
                  ),
                  child: const Text('ยกเลิก / ล้างข้อมูล',
                      style: TextStyle(
                          fontSize: 18,
                          color: Colors.red,
                          fontWeight: FontWeight.bold)),
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  // --- Widget ตัวช่วยสร้าง UI (Helper Widgets) เพื่อความสะอาดของโค้ด ---

  Widget _buildInputLabel(String label) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Padding(
        padding: const EdgeInsets.only(bottom: 8),
        child: Text(label,
            style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Color(0xff333333))),
      ),
    );
  }

  Widget _buildTextField(TextEditingController ctrl, String hint, IconData icon,
      {bool isNumber = false}) {
    return TextField(
      controller: ctrl,
      keyboardType: isNumber
          ? const TextInputType.numberWithOptions(decimal: true)
          : TextInputType.text,
      decoration: InputDecoration(
        filled: true,
        fillColor: Colors.white,
        prefixIcon: Icon(icon, color: const Color(0xff4CAF50)),
        hintText: hint,
        border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none),
      ),
    );
  }

  Widget _buildDateField() {
    return TextField(
      controller: foodDateCtrl,
      readOnly: true,
      onTap: pickDate,
      decoration: InputDecoration(
        filled: true,
        fillColor: Colors.white,
        prefixIcon: const Icon(Icons.calendar_month, color: Color(0xff4CAF50)),
        hintText: 'เลือกวันที่กิน',
        border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none),
      ),
    );
  }

  Widget _buildMealSelector() {
    List<String> meals = ['เช้า', 'กลางวัน', 'เย็น', 'ว่าง'];
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: meals.map((meal) {
        bool isSelected = foodMeal == meal;
        return Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 2),
            child: ElevatedButton(
              onPressed: () => setState(() => foodMeal = meal),
              style: ElevatedButton.styleFrom(
                padding: EdgeInsets.zero,
                backgroundColor:
                    isSelected ? const Color(0xffFFB74D) : Colors.grey[300],
                elevation: isSelected ? 3 : 0,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10)),
              ),
              child: Text(meal,
                  style: TextStyle(
                      color: isSelected ? Colors.white : Colors.black54,
                      fontWeight:
                          isSelected ? FontWeight.bold : FontWeight.normal)),
            ),
          ),
        );
      }).toList(),
    );
  }
}
