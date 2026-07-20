// 2.1
abstract class MenuItem {
  final String name;
  final double basePrice;

  static int itemCount = 0;

  MenuItem(this.name, this.basePrice) {
    itemCount++;
  }

  double price();

  void show() {
    print('$name - ${price()} บาท');
  }
}

// 2.2
class Drink extends MenuItem {
  final int toppings;

  Drink(String name, double basePrice, this.toppings) : super(name, basePrice);

  @override
  double price() {
    return basePrice + (10 * toppings);
  }
}

class Food extends MenuItem {
  final String size;

  Food(String name, double basePrice, this.size) : super(name, basePrice);

  @override
  double price() {
    double multiplier;
    switch (size) {
      case 'S':
        multiplier = 1.0;
        break;
      case 'M':
        multiplier = 1.2;
        break;
      case 'L':
        multiplier = 1.5;
        break;
      default:
        multiplier = 1.0;
    }
    return basePrice * multiplier;
  }
}

// 2.4
class Wallet {
  double _balance;

  Wallet(this._balance);

  double get balance {
    return _balance;
  }

  set balance(double value) {
    if (value < 0) {
      print('ผิดพลาด: ยอดเงินติดลบไม่ได้');
      return;
    }
    _balance = value;
  }

  bool pay(double amount) {
    if (amount <= _balance) {
      _balance = _balance - amount;
      return true;
    } else {
      print('ยอดเงินไม่พอ');
      return false;
    }
  }
}

// 2.5
enum OrderStatus { pending, paid, cancelled }

String statusText(OrderStatus status) {
  switch (status) {
    case OrderStatus.pending:
      return 'รอชำระเงิน';
    case OrderStatus.paid:
      return 'ชำระเงินแล้ว';
    case OrderStatus.cancelled:
      return 'ยกเลิกคำสั่งซื้อ';
  }
}

void main() {
  // 2.3
  List<MenuItem> order = [
    Drink('ลาเต้', 55, 1),
    Food('ข้าวผัด', 60, 'L'),
    Drink('อเมริกาโน่', 45, 0),
  ];

  double total = 0;
  for (var item in order) {
    item.show();
    total = total + item.price();
  }
  print('ยอดรวมทั้งสิ้น: $total บาท');
  print('---');

  // 2.4
  Wallet wallet = Wallet(300);

  wallet.balance = -50;

  if (wallet.pay(200)) {
    print('ชำระเงินสำเร็จ');
    print('สถานะ: ${statusText(OrderStatus.paid)}');
  }
  print('ยอดคงเหลือ: ${wallet.balance} บาท');

  if (!wallet.pay(500)) {
    print('สถานะ: ${statusText(OrderStatus.pending)}');
  }
  print('ยอดคงเหลือ: ${wallet.balance} บาท');
  print('---');

  // 2.5
  print('จำนวนรายการเมนูที่ถูกสร้าง: ${MenuItem.itemCount}');
}
