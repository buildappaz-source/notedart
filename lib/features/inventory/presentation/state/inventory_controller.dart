import 'package:flutter/material.dart';

class InventoryController extends ChangeNotifier {
  int counter = 0;
  double sliderValue = 72;
  bool syncEnabled = true;
  bool featureChecked = true;
  String noteText = '';


  void incrementCounter() {
    counter += 1;
    notifyListeners();
  }

  void resetCounter() {
    counter = 0;
    notifyListeners();
  }

  void setSliderValue(double value) {
    sliderValue = value;
    notifyListeners();
  }

  void toggleSync(bool value) {
    syncEnabled = value;
    notifyListeners();
  }

  void toggleChecked(bool value) {
    featureChecked = value;
    notifyListeners();
  }

  void updateNote(String value) {
    noteText = value;
    notifyListeners();
  }

  Future<void> runIncrementCounterFlow(BuildContext context) async {
    counter += 1;
    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Sayğac yeniləndi')));
    notifyListeners();
  }

  Future<void> runOpenDetailsFlow(BuildContext context) async {
    Navigator.of(context).pushNamed('/detailsscreen');
    notifyListeners();
  }
}
