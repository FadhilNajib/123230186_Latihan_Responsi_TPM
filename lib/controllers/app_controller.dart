import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import '../main.dart'; 
import '../views/main_dashboard_view.dart';
import '../views/login_view.dart';

class AppController extends GetxController {
  var isLoading = false.obs;
  var characters = [].obs;
  var spells = [].obs;
  var favoriteSpells = [].obs;

  final Box spellBox = Hive.box('favorite_spells');

  @override
  void onInit() {
    super.onInit();
    loadFavorites();
  }

  // --- LOGIKA LOGIN & LOGOUT ---
  Future<void> login(String username, String password) async {
    if (username == 'admin' && password == 'admin') {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      await prefs.setBool('isLoggedIn', true);
      
      Get.snackbar('Success', 'Login Successful', 
        backgroundColor: Colors.green, colorText: Colors.white);
      
      Get.offAll(() => const MainDashboardView());
    } else {
      Get.snackbar('Error', 'Invalid username or password', 
        backgroundColor: Colors.red, colorText: Colors.white);
    }
  }

  Future<void> logout() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.clear();
    Get.offAll(() => LoginView());
    Get.snackbar('Success', 'Logout Successful', 
      backgroundColor: Colors.green, colorText: Colors.white);
  }

  // --- LOGIKA API ---
  Future<void> fetchCharacters() async {
    isLoading.value = true;
    try {
      final response = await http.get(Uri.parse('https://potterapi-fedeperin.vercel.app/en/characters'));
      if (response.statusCode == 200) {
        characters.value = json.decode(response.body);
      }
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> fetchSpells() async {
    isLoading.value = true;
    try {
      final response = await http.get(Uri.parse('https://potterapi-fedeperin.vercel.app/en/spells'));
      if (response.statusCode == 200) {
        spells.value = json.decode(response.body);
      }
    } finally {
      isLoading.value = false;
    }
  }

  // --- LOGIKA FAVORIT & NOTIFIKASI ---
  void loadFavorites() {
    favoriteSpells.value = spellBox.values.toList();
  }

  bool isFavorite(String spellName) {
    return spellBox.containsKey(spellName);
  }

  Future<void> toggleFavorite(Map spell) async {
    String spellName = spell['spell'];
    if (spellBox.containsKey(spellName)) {
      await spellBox.delete(spellName);
      Get.snackbar('Removed', '$spellName removed from favorites', backgroundColor: Colors.red, colorText: Colors.white);
    } else {
      await spellBox.put(spellName, spell);
      Get.snackbar('Added', '$spellName added to favorites', backgroundColor: Colors.green, colorText: Colors.white);
    }
    loadFavorites();
    update();
  }

  Future<void> deleteFavoriteWithNotification(String spellName) async {
    await spellBox.delete(spellName);
    loadFavorites();
    update();
    
    const AndroidNotificationDetails androidPlatformChannelSpecifics = AndroidNotificationDetails(
      'spell_channel', 'Spell Notifications',
      importance: Importance.max, priority: Priority.high,
    );
    const NotificationDetails platformChannelSpecifics = NotificationDetails(android: androidPlatformChannelSpecifics);
    await flutterLocalNotificationsPlugin.show(
      id: 0, title: 'Delete notification', body: 'You deleted $spellName from your fav list', notificationDetails: platformChannelSpecifics,
    );
  }
}