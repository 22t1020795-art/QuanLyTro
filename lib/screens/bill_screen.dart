import 'package:flutter/material.dart';
import '../models/bill.dart';
import '../utils/money.dart';
import '../services/storage_service.dart';

class BillScreen extends StatefulWidget {
  const BillScreen({super.key});

  @override
  State<BillScreen> createState() => _BillScreenState();
}

class _BillScreenState extends State<BillScreen> {
  List<Bill> bills = [];

  @override
  void initState() {
    super.initState();
    loadBills();
  }

  void loadBills() async {
    bills = await StorageService.loadBills();
    setState(() {});
  }

  int get totalRevenue =>
      bills.where((b) => b.isPaid).fold(0, (s, b) => s + b.total);

  void save() => StorageService.saveBills(bills);

  void showBillDialog({Bill? b, int? i}) {
    final room = TextEditingController(text: b?.room ?? "");
    final roomFee = TextEditingController(text: b?.roomFee.toString() ?? "");
    final elec = TextEditingController(text: b?.electric.toString() ?? "");
    final water = TextEditingController(text: b?.water.toString() ?? "");
    final wifi = TextEditingController(text: b?.wifi.toString() ?? "");
    final trash = TextEditingController(text: b?.trash.toString() ?? "");

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(b == null ? "Thêm bill" : "Sửa bill"),
        content: SingleChildScrollView(
          child: Column(
            children: [
              TextField(controller: room, decoration: const InputDecoration(labelText: "Số phòng")),
              TextField(controller: roomFee, decoration: const InputDecoration(labelText: "Tiền phòng"), keyboardType: TextInputType.number),
              TextField(controller: elec, decoration: const InputDecoration(labelText: "Tiền điện"), keyboardType: TextInputType.number),
              TextField(controller: water, decoration: const InputDecoration(labelText: "Tiền nước"), keyboardType: TextInputType.number),
              TextField(controller: wifi, decoration: const InputDecoration(labelText: "Wifi"), keyboardType: TextInputType.number),
              TextField(controller: trash, decoration: const InputDecoration(labelText: "Rác"), keyboardType: TextInputType.number),
            ],
          ),
        ),
        actions: [
          ElevatedButton(
            onPressed: () {
              final newBill = Bill(
                room: room.text,
                roomFee: int.tryParse(roomFee.text) ?? 0,
                electric: int.tryParse(elec.text) ?? 0,
                water: int.tryParse(water.text) ?? 0,
                wifi: int.tryParse(wifi.text) ?? 0,
                trash: int.tryParse(trash.text) ?? 0,
                isPaid: b?.isPaid ?? false,
              );

              setState(() {
                b == null ? bills.add(newBill) : bills[i!] = newBill;
              });

              save();
              Navigator.pop(context);
            },
            child: const Text("Lưu"),
          )
        ],
      ),
    );
  }

  void deleteBill(int i) {
    setState(() => bills.removeAt(i));
    save();
  }

  void markPaid(Bill b) {
    setState(() => b.isPaid = true);
    save();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Danh sách bill")),
      floatingActionButton: FloatingActionButton(
        onPressed: () => showBillDialog(),
        child: const Icon(Icons.add),
      ),
      body: Column(
        children: [
          Card(
            margin: const EdgeInsets.all(12),
            child: ListTile(
              title: const Text("TỔNG DOANH THU"),
              trailing: Text(
                formatMoney(totalRevenue),
                style: const TextStyle(color: Colors.green, fontWeight: FontWeight.bold),
              ),
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: bills.length,
              itemBuilder: (_, i) {
                final b = bills[i];
                return Card(
                  child: ListTile(
                    title: Text("Phòng ${b.room} - ${formatMoney(b.total)}"),
                    subtitle: Text(b.isPaid ? "Đã đóng" : "Chưa đóng"),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.edit),
                          onPressed: () => showBillDialog(b: b, i: i),
                        ),
                        IconButton(
                          icon: Icon(Icons.check, color: b.isPaid ? Colors.grey : Colors.green),
                          onPressed: () => markPaid(b),
                        ),
                        IconButton(
                          icon: const Icon(Icons.delete, color: Colors.red),
                          onPressed: () => deleteBill(i),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
