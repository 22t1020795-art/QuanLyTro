import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/room.dart';
import '../models/tenant.dart';
import '../models/bill.dart';

class StorageService {
  static Future<void> saveRooms(List<Room> rooms) async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setString(
      'rooms',
      jsonEncode(rooms.map((e) => e.toJson()).toList()),
    );
  }

  static Future<List<Room>> loadRooms() async {
    final prefs = await SharedPreferences.getInstance();
    final data = prefs.getString('rooms');
    if (data == null) return [];
    return (jsonDecode(data) as List)
        .map((e) => Room.fromJson(e))
        .toList();
  }

  static Future<void> saveTenants(List<Tenant> tenants) async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setString(
      'tenants',
      jsonEncode(tenants.map((e) => e.toJson()).toList()),
    );
  }

  static Future<List<Tenant>> loadTenants() async {
    final prefs = await SharedPreferences.getInstance();
    final data = prefs.getString('tenants');
    if (data == null) return [];
    return (jsonDecode(data) as List)
        .map((e) => Tenant.fromJson(e))
        .toList();
  }

  static Future<void> saveBills(List<Bill> bills) async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setString(
      'bills',
      jsonEncode(bills.map((e) => e.toJson()).toList()),
    );
  }

  static Future<List<Bill>> loadBills() async {
    final prefs = await SharedPreferences.getInstance();
    final data = prefs.getString('bills');
    if (data == null) return [];
    return (jsonDecode(data) as List)
        .map((e) => Bill.fromJson(e))
        .toList();
  }
}
