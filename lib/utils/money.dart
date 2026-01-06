import 'package:intl/intl.dart';

String formatMoney(int money) {
  return NumberFormat("#,###", "vi_VN").format(money) + " VNĐ";
}
