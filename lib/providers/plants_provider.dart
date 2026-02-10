import 'package:flutter/material.dart';
import '../models/plant.dart';

class PlantsProvider with ChangeNotifier {

  final List<Plant> _items = [
    Plant(id: '1', name: 'Монстера', location: 'Гостиная', wateringDays: 7),
    Plant(id: '2', name: 'Кактус', location: 'Окно', wateringDays: 14),
  ];

  List<Plant> get items => [..._items]; 


  void addPlant(String name, String location, int days) {
    final newPlant = Plant(
      id: DateTime.now().toString(),
      name: name,
      location: location,
      wateringDays: days,
    );
    _items.add(newPlant);
    notifyListeners(); 
  }

  
  void deletePlant(String id) {
    _items.removeWhere((plant) => plant.id == id);
    notifyListeners();
  }
}