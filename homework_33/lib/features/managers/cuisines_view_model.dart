import 'package:flutter/material.dart';
import 'package:homework_33/core/client.dart';

class HomeViewModel extends ChangeNotifier {
  List products = [];
  bool isLoading = false;

  Future<void> getProduct() async {
    isLoading = true;
    notifyListeners();

    try {
      final response = await dio.get("/cuisines/list");
      if (response.statusCode == 200) {
        products = response.data;
      } else {
        products = [];
        print("Server xatosi: ${response.statusCode}");
      }
    } catch (e) {
      print("Xatolik: $e");
      products = [];
    }

    isLoading = false;
    notifyListeners();
  }
}
