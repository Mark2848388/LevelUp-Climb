import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/climb_route.dart';
import '../models/climb_session.dart';

class ClimbStore {
  static const _routesKey = 'climb_routes_v1';
  static const _sessionsKey = 'climb_sessions_v1';

  static Future<List<ClimbRoute>> routes() async {
    final p = await SharedPreferences.getInstance();
    final raw = p.getString(_routesKey);
    if (raw == null) return [];
    try {
      return (jsonDecode(raw) as List)
          .map((e) => ClimbRoute.fromJson(Map<String, dynamic>.from(e))).toList();
    } catch (_) { return []; }
  }

  static Future<void> saveRoutes(List<ClimbRoute> items) async {
    final p = await SharedPreferences.getInstance();
    await p.setString(_routesKey, jsonEncode(items.map((e) => e.toJson()).toList()));
  }

  static Future<List<ClimbSession>> sessions() async {
    final p = await SharedPreferences.getInstance();
    final raw = p.getString(_sessionsKey);
    if (raw == null) return [];
    try {
      return (jsonDecode(raw) as List)
          .map((e) => ClimbSession.fromJson(Map<String, dynamic>.from(e))).toList();
    } catch (_) { return []; }
  }

  static Future<void> saveSessions(List<ClimbSession> items) async {
    final p = await SharedPreferences.getInstance();
    await p.setString(_sessionsKey, jsonEncode(items.map((e) => e.toJson()).toList()));
  }
}
