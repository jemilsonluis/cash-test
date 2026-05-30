import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class HomeViewmodel extends ChangeNotifier {
  int timeWithCache = 0;
  int timeWithoutCache = 0;

  final dio = Dio();

  Future<void> request() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();

    final value = prefs.getString("request");
    final stopwatch = Stopwatch()..start();

    if (value != null) {
      stopwatch.stop();
      timeWithCache = stopwatch.elapsedMicroseconds;
    } else {
      final data = await dio.get("http://localhost:1011/teste");
      stopwatch.stop();
      timeWithoutCache = stopwatch.elapsedMicroseconds;
      prefs.setString("request", data.toString());
    }

    notifyListeners();
  }

  Future<void> restart() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();

    await prefs.remove("request");
    timeWithCache = 0;
    timeWithoutCache = 0;
    notifyListeners();
  }
}
