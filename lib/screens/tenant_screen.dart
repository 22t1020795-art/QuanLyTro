import 'package:flutter/material.dart';
import '../models/tenant.dart';
import '../services/storage_service.dart';

class TenantScreen extends StatefulWidget {
  const TenantScreen({super.key});

  @override
  State<TenantScreen> createState() => _TenantScreenState();
}

class _TenantScreenState extends State<TenantScreen> {
  List<Tenant> tenants = [];

  @override
  void initState() {
    super.initState();
    loadData();   // ⚡ Load dữ liệu khi mở app
  }

  void loadData() async {
    tenants = await StorageService.loadTenants();   // ⚡ Load từ SharedPreferences
    setState(() {});
  }

  void showDialogTenant({Tenant? t, int? i}) {
    final name = TextEditingController(text: t?.name ?? "");
    final phone = TextEditingController(text: t?.phone ?? "");
    final cccd = TextEditingController(text: t?.cccd ?? "");
    final room = TextEditingController(text: t?.room ?? "");

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(t == null ? "Thêm người thuê" : "Sửa thông tin"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(controller: name, decoration: const InputDecoration(labelText: "Họ tên")),
            TextField(controller: phone, decoration: const InputDecoration(labelText: "SĐT")),
            TextField(controller: cccd, decoration: const InputDecoration(labelText: "CCCD")),
            TextField(controller: room, decoration: const InputDecoration(labelText: "Phòng thuê")),
          ],
        ),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Hủy")),
          ElevatedButton(
            onPressed: () {
              final newT = Tenant(
                name: name.text,
                phone: phone.text,
                cccd: cccd.text,
                room: room.text,
              );

              setState(() {
                if (t == null) {
                  tenants.add(newT);         // ADD
                } else {
                  tenants[i!] = newT;        // EDIT
                }
              });

              StorageService.saveTenants(tenants);   // ⚡ SAVE SAU MỖI LẦN THÊM/SỬA

              Navigator.pop(context);
            },
            child: const Text("Lưu"),
          )
        ],
      ),
    );
  }

  void deleteTenant(int index) {
    setState(() {
      tenants.removeAt(index);
    });
    StorageService.saveTenants(tenants);  // ⚡ Save khi xóa
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Người thuê phòng")),
      floatingActionButton: FloatingActionButton(
          onPressed: () => showDialogTenant(),
          child: const Icon(Icons.add)),
      body: tenants.isEmpty
          ? const Center(child: Text("Chưa có người thuê"))
          : ListView.builder(
              itemCount: tenants.length,
              itemBuilder: (_, i) {
                final t = tenants[i];
                return ListTile(
                  title: Text(t.name),
                  subtitle: Text("Phòng ${t.room} | ${t.phone}"),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                          icon: const Icon(Icons.edit),
                          onPressed: () => showDialogTenant(t: t, i: i)),
                      IconButton(
                          icon: const Icon(Icons.delete, color: Colors.red),
                          onPressed: () => deleteTenant(i)),
                    ],
                  ),
                );
              },
            ),
    );
  }
}
