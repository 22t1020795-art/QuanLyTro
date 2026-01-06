import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'room_screen.dart';
import 'tenant_screen.dart';
import 'bill_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  // Hàm đăng xuất
  Future<void> logout(BuildContext context) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('loggedIn');  // XÓA TRẠNG THÁI ĐĂNG NHẬP

    Navigator.pushReplacementNamed(context, '/login'); // QUAY VỀ MÀN LOGIN
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Quản lý phòng trọ"),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () => logout(context), // GỌI ĐĂNG XUẤT
          )
        ],
      ),

      body: GridView.count(
        crossAxisCount: 2,
        padding: const EdgeInsets.all(16),
        children: [
          homeItem(context, "Quản lý phòng", Icons.home, const RoomScreen()),
          homeItem(context, "Người thuê", Icons.people, const TenantScreen()),
          homeItem(context, "Danh sách bill", Icons.receipt, const BillScreen()),
        ],
      ),
    );
  }

  Widget homeItem(BuildContext ctx, String title, IconData icon, Widget screen) {
    return Card(
      elevation: 6,
      child: InkWell(
        onTap: () => Navigator.push(
          ctx, 
          MaterialPageRoute(builder: (_) => screen),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 48),
            const SizedBox(height: 10),
            Text(title),
          ],
        ),
      ),
    );
  }
}
