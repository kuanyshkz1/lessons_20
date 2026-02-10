import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/plant.dart';
import '../providers/plants_provider.dart';

class PlantDetailScreen extends StatelessWidget {
  final Plant plant;

  const PlantDetailScreen({super.key, required this.plant});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(plant.name)),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Расположение: ${plant.location}', style: const TextStyle(fontSize: 18)),
            const SizedBox(height: 10),
            Text('Полив каждые ${plant.wateringDays} дн.', style: const TextStyle(fontSize: 18)),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                icon: const Icon(Icons.delete),
                label: const Text('Удалить растение'),
                style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
                onPressed: () {
                  
                  Provider.of<PlantsProvider>(context, listen: false).deletePlant(plant.id);
                  Navigator.of(context).pop(); 
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}