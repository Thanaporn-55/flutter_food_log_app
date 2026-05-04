class Food {
  String? id; // เปลี่ยนจาก int? foodId เป็น String? id
  String? foodName;
  String? foodMeal;
  double? foodPrice;
  int? foodPerson;
  String? foodDate;

  Food({
    this.id,
    this.foodName,
    this.foodMeal,
    this.foodPrice,
    this.foodPerson,
    this.foodDate,
  });

  Food.fromJson(Map<String, dynamic> json) {
    id = json['id']; // เปลี่ยนให้ตรงกับชื่อคอลัมน์ในภาพ
    foodName = json['foodName'];
    foodMeal = json['foodMeal'];
    foodPrice = json['foodPrice']?.toDouble();
    foodPerson = json['foodPerson'];
    foodDate = json['foodDate'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (id != null) data['id'] = id; // ส่ง id ไปเมื่อมีการ update
    data['foodName'] = foodName;
    data['foodMeal'] = foodMeal;
    data['foodPrice'] = foodPrice;
    data['foodPerson'] = foodPerson;
    data['foodDate'] = foodDate;
    return data;
  }
}
