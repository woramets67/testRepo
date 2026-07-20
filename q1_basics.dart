// 1.1
const double vatRate = 0.07;

// 1.4
double calcTotal({required int price, required int qty, double discount = 0}) {
  return (price * qty - discount) * (1 + vatRate);
}

void main() {
  // 1.1
  final String shopName = 'Dart Cafe';

  print('ร้าน: $shopName');
  print('อัตราภาษี (vatRate): $vatRate');
  print('---');

  // 1.2
  List<String> categories = ['เครื่องดื่ม', 'ของคาว', 'ของหวาน'];

  Map<String, int> menu = {
    'ลาเต้': 55,
    'ข้าวผัด': 60,
    'เอสเปรสโซ่': 45,
    'น้ำเปล่า': 20,
  };

  print('หมวดเมนู: $categories');
  print('จำนวนเมนูทั้งหมด: ${menu.length} รายการ');
  print('ราคาลาเต้: ${menu['ลาเต้']} บาท');
  print('---');

  // 1.3
  print('เมนูราคาตั้งแต่ 50 บาทขึ้นไป:');
  for (var item in menu.entries) {
    if (item.value >= 50) {
      print('${item.key} : ${item.value} บาท');
    }
  }
  print('---');

  // 1.4
  print('ยอดสุทธิ (ไม่มีส่วนลด): ${calcTotal(price: 55, qty: 2)} บาท');
  print(
    'ยอดสุทธิ (ส่วนลด 10 บาท): ${calcTotal(price: 55, qty: 2, discount: 10)} บาท',
  );
  print('---');

  // 1.5
  String? coupon;

  print('ความยาวคูปอง: ${coupon?.length ?? 0}');

  coupon ??= 'NO-COUPON';
  print('คูปองหลังกำหนดค่า: $coupon');
}
