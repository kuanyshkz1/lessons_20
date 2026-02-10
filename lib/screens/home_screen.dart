import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/plants_provider.dart';
import './add_plant_screen.dart'; // Создадим ниже
import './plant_detail_screen.dart'; // Создадим ниже

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Мои Растения 🌿')),
      body: Consumer<PlantsProvider>(
        builder: (ctx, plantsData, child) => ListView.builder(
          itemCount: plantsData.items.length,
          itemBuilder: (ctx, index) {
            final plant = plantsData.items[index];
            return Card(
              margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              child: ListTile(
                leading: CircleAvatar(
                  backgroundColor: Colors.green,
                  child: Text(plant.wateringDays.toString()),
                ),
                title: Text(plant.name, style: const TextStyle(fontWeight: FontWeight.bold)),
                subtitle: Text(plant.location),
                trailing: const Icon(Icons.arrow_forward_ios, size: 14),
                onTap: () {
                  // Навигация на экран деталей
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (ctx) => PlantDetailScreen(plant: plant),
                    ),
                  );
                },
              ),
            );
          },
        ),
      ),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () {
          Navigator.of(context).push(
             MaterialPageRoute(builder: (ctx) => const AddPlantScreen()),
          );
        },
      ),
    );
  }
}