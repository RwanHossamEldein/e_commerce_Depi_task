import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ItemsDatas with ChangeNotifier {
  List<Map<String, dynamic>> items = [];
  String isSaved = 'is saved';
  void setItems(List<Map<String, dynamic>> newItems) {
    items = newItems;
    filteredItems = newItems;
    notifyListeners();
  }

  List<Map<String, dynamic>> cart = [];

  void addItem(Map<String, dynamic> item) {
    cart.add(item);
    savedItems();
    notifyListeners();
  }

  void removeItem(Map<String, dynamic> item) {
    cart.remove(item);
    savedItems();
    notifyListeners();
  }

  List<Map<String, dynamic>> filteredItems = [];

  void searchItems(String query) {
    if (query.isEmpty) {
      filteredItems = items;
    } else {
      filteredItems =
          items
              .where(
                (item) => item["category"].toLowerCase().contains(
                  query.toLowerCase(),
                ),
              )
              .toList();
    }
    notifyListeners();
  }

  void savedItems() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    List<String> cartStrings = cart.map((item) => jsonEncode(item)).toList();
    await prefs.setStringList(isSaved, cartStrings);
  }

  Future<void> loadSavedItems() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    List<String>? cartStrings = prefs.getStringList(isSaved);

    if (cartStrings != null) {
      cart =
          cartStrings
              .map((item) => jsonDecode(item) as Map<String, dynamic>)
              .toList();
      notifyListeners();
    }
  }
}
