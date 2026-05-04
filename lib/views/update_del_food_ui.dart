import 'package:flutter/material.dart';
import 'package:flutter_food_log_app/models/food.dart';
import 'package:flutter_food_log_app/services/supabase_service.dart';

class UpdateDelFoodUi extends StatefulWidget {
  final Food food;

  const UpdateDelFoodUi({super.key, required this.food});

  @override
  State<UpdateDelFoodUi> createState() => _UpdateDelFoodUiState();
}

class _UpdateDelFoodUiState extends State<UpdateDelFoodUi> {
  late TextEditingController foodNameCtrl;
  late TextEditingController foodPriceCtrl;
  late TextEditingController foodPersonCtrl;
  late String foodMeal;
  bool _isLoading = false; // สำหรับแสดง Loading

  @override
  void initState() {
    super.initState();
    foodNameCtrl = TextEditingController(text: widget.food.foodName);
    foodPriceCtrl =
        TextEditingController(text: widget.food.foodPrice?.toStringAsFixed(0));
    foodPersonCtrl =
        TextEditingController(text: widget.food.foodPerson?.toString());
    foodMeal = widget.food.foodMeal ?? 'เช้า';
  }

  @override
  void dispose() {
    foodNameCtrl.dispose();
    foodPriceCtrl.dispose();
    foodPersonCtrl.dispose();
    super.dispose();
  }

  // ฟังก์ชันอัปเดตข้อมูล
  void updateFood() async {
    if (foodNameCtrl.text.isEmpty || foodPriceCtrl.text.isEmpty) {
      _showSnackBar('กรุณากรอกข้อมูลสำคัญให้ครบ', Colors.orange);
      return;
    }

    setState(() => _isLoading = true);

    try {
      Food updatedFood = Food(
        id: widget.food.id, // ใช้ id เดิม (UUID)
        foodName: foodNameCtrl.text.trim(),
        foodMeal: foodMeal,
        foodPrice: double.tryParse(foodPriceCtrl.text) ?? 0.0,
        foodPerson: int.tryParse(foodPersonCtrl.text) ?? 1,
        foodDate: widget.food.foodDate,
      );

      final service = SupabaseService();
      await service.updateFood(updatedFood);

      if (mounted) {
        _showSnackBar('อัปเดตข้อมูลสำเร็จ ✨', Colors.green);
        Navigator.pop(context, true);
      }
    } catch (e) {
      _showSnackBar('เกิดข้อผิดพลาด: $e', Colors.red);
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  // ฟังก์ชันลบข้อมูล
  void deleteFood() async {
    setState(() => _isLoading = true);
    try {
      final service = SupabaseService();
      await service.deleteFood(widget.food.id!); // ส่ง UUID ไปลบ

      if (mounted) {
        _showSnackBar('ลบรายการเรียบร้อยแล้ว 🗑️', Colors.blueGrey);
        Navigator.pop(context, true);
      }
    } catch (e) {
      _showSnackBar('ลบไม่สำเร็จ: $e', Colors.red);
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  void _showSnackBar(String msg, Color color) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
          content: Text(msg),
          backgroundColor: color,
          duration: const Duration(seconds: 2)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffFFF8E1),
      appBar: AppBar(
        backgroundColor: const Color(0xff4CAF50),
        elevation: 0,
        title: const Text('แก้ไข/ลบ รายการกิน 📝',
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        centerTitle: true,
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white),
        ),
      ),
      body: Stack(
        children: [
          SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 30),
              child: Column(
                children: [
                  _buildInputLabel('📅 วันที่กิน (แก้ไขไม่ได้)'),
                  _buildReadOnlyField(widget.food.foodDate ?? "-"),
                  const SizedBox(height: 20),
                  _buildInputLabel('กินอะไร'),
                  _buildTextField(foodNameCtrl, 'ชื่ออาหาร', Icons.restaurant),
                  const SizedBox(height: 20),
                  _buildInputLabel('มื้ออาหาร'),
                  const SizedBox(height: 10),
                  _buildMealSelector(),
                  const SizedBox(height: 20),
                  _buildInputLabel('ราคา (บาท)'),
                  _buildTextField(foodPriceCtrl, 'ราคา', Icons.attach_money,
                      isNumber: true),
                  const SizedBox(height: 20),
                  _buildInputLabel('จำนวนคน'),
                  _buildTextField(foodPersonCtrl, 'คน', Icons.people,
                      isNumber: true),
                  const SizedBox(height: 40),
                  _buildActionButton(
                    label: 'บันทึกการแก้ไข',
                    color: const Color(0xff4CAF50),
                    onPressed: _isLoading ? null : updateFood,
                  ),
                  const SizedBox(height: 15),
                  _buildActionButton(
                    label: 'ลบรายการนี้',
                    color: Colors.redAccent,
                    onPressed: _isLoading ? null : () => _confirmDelete(),
                  ),
                ],
              ),
            ),
          ),
          if (_isLoading)
            const Center(
                child: CircularProgressIndicator(color: Color(0xff4CAF50))),
        ],
      ),
    );
  }

  // --- UI Helpers ---

  Widget _buildReadOnlyField(String value) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
          color: Colors.grey[200], borderRadius: BorderRadius.circular(12)),
      child: Text(value,
          style: const TextStyle(fontSize: 16, color: Colors.black54)),
    );
  }

  void _confirmDelete() {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        title: const Text('ยืนยันการลบ'),
        content:
            const Text('คุณแน่ใจหรือไม่ที่จะลบรายการนี้? ข้อมูลจะหายไปถาวร'),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(ctx), child: const Text('ยกเลิก')),
          TextButton(
            onPressed: () {
              Navigator.pop(ctx);
              deleteFood();
            },
            child: const Text('ลบ', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  Widget _buildInputLabel(String label) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Padding(
        padding: const EdgeInsets.only(bottom: 8),
        child: Text(label,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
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

  Widget _buildMealSelector() {
    List<String> meals = ['เช้า', 'กลางวัน', 'เย็น', 'ว่าง'];
    return Row(
      children: meals.map((meal) {
        bool isSelected = foodMeal == meal;
        return Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 2),
            child: ElevatedButton(
              onPressed: () => setState(() => foodMeal = meal),
              style: ElevatedButton.styleFrom(
                backgroundColor:
                    isSelected ? const Color(0xffFFB74D) : Colors.grey[300],
                elevation: isSelected ? 2 : 0,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10)),
                padding: const EdgeInsets.symmetric(vertical: 10),
              ),
              child: Text(meal,
                  style: TextStyle(
                      color: isSelected ? Colors.white : Colors.black54,
                      fontSize: 12,
                      fontWeight:
                          isSelected ? FontWeight.bold : FontWeight.normal)),
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildActionButton(
      {required String label, required Color color, VoidCallback? onPressed}) {
    return SizedBox(
      width: double.infinity,
      height: 55,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
          elevation: 3,
        ),
        child: Text(label,
            style: const TextStyle(
                fontSize: 18,
                color: Colors.white,
                fontWeight: FontWeight.bold)),
      ),
    );
  }
}
