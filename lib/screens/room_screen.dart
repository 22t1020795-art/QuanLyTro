import 'package:flutter/material.dart';
import '../models/room.dart';
import '../utils/money.dart';
import '../services/storage_service.dart';

class RoomScreen extends StatefulWidget {
  const RoomScreen({super.key});

  @override
  State<RoomScreen> createState() => _RoomScreenState();
}

class _RoomScreenState extends State<RoomScreen> {
  List<Room> rooms = [];

  @override
  void initState() {
    super.initState();
    loadData();   // ⚡ Load dữ liệu khi mở app
  }

  void loadData() async {
    rooms = await StorageService.loadRooms();   // ⚡ Lấy dữ liệu đã lưu
    setState(() {});
  }

  void showRoomDialog({Room? room, int? index}) {
    final nameCtrl = TextEditingController(text: room?.tenantName ?? "");
    final monthCtrl = TextEditingController(text: room?.months.toString() ?? "");
    final priceCtrl = TextEditingController(text: room?.price.toString() ?? "");
    final roomCtrl = TextEditingController(text: room?.roomNumber ?? "");

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(room == null ? "Thêm phòng" : "Sửa phòng"),
        content: SingleChildScrollView(
          child: Column(
            children: [
              TextField(
                  controller: nameCtrl,
                  decoration: const InputDecoration(labelText: "Họ tên người thuê")),
              TextField(
                  controller: monthCtrl,
                  decoration: const InputDecoration(labelText: "Thời hạn thuê (tháng)"),
                  keyboardType: TextInputType.number),
              TextField(
                  controller: priceCtrl,
                  decoration: const InputDecoration(labelText: "Giá phòng"),
                  keyboardType: TextInputType.number),
              TextField(
                  controller: roomCtrl,
                  decoration: const InputDecoration(labelText: "Số phòng")),
            ],
          ),
        ),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Hủy")),
          ElevatedButton(
            onPressed: () {
              final newRoom = Room(
                tenantName: nameCtrl.text,
                months: int.parse(monthCtrl.text),
                price: int.parse(priceCtrl.text),
                roomNumber: roomCtrl.text,
              );

              setState(() {
                if (room == null) {
                  rooms.add(newRoom);                 // ADD
                } else {
                  rooms[index!] = newRoom;            // EDIT
                }
              });

              StorageService.saveRooms(rooms);        // ⚡ Save sau khi thêm/sửa

              Navigator.pop(context);
            },
            child: const Text("Lưu"),
          ),
        ],
      ),
    );
  }

  void deleteRoom(int index) {
    setState(() {
      rooms.removeAt(index);
    });
    StorageService.saveRooms(rooms);    // ⚡ Save sau khi xóa
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Quản lý phòng")),
      floatingActionButton: FloatingActionButton(
        onPressed: () => showRoomDialog(),
        child: const Icon(Icons.add),
      ),
      body: rooms.isEmpty
          ? const Center(child: Text("Chưa có phòng nào"))
          : ListView.builder(
              itemCount: rooms.length,
              itemBuilder: (_, i) {
                final r = rooms[i];
                return Card(
                  child: ListTile(
                    title: Text("Phòng ${r.roomNumber} - ${r.tenantName}"),
                    subtitle: Text(
                        "Giá: ${formatMoney(r.price)} | ${r.months} tháng"),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                            icon: const Icon(Icons.edit),
                            onPressed: () =>
                                showRoomDialog(room: r, index: i)),
                        IconButton(
                            icon: const Icon(Icons.delete, color: Colors.red),
                            onPressed: () => deleteRoom(i)),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }
}
