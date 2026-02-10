import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/plants_provider.dart';

class AddPlantScreen extends StatefulWidget {
  const AddPlantScreen({super.key});

  @override
  State<AddPlantScreen> createState() => _AddPlantScreenState();
}

class _AddPlantScreenState extends State<AddPlantScreen> {
  final _nameController = TextEditingController();
  final _locationController = TextEditingController();
  final _daysController = TextEditingController();

  void _submitData() {
    if (_nameController.text.isEmpty) return;
    
    // Добавляем через провайдер
    Provider.of<PlantsProvider>(context, listen: false).addPlant(
      _nameController.text,
      _locationController.text,
      int.tryParse(_daysController.text) ?? 1,
    );
    Navigator.of(context).pop(); // Закрываем экран
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Добавить растение')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(controller: _nameController, decoration: const InputDecoration(labelText: 'Название')),
            TextField(controller: _locationController, decoration: const InputDecoration(labelText: 'Где стоит?')),
            TextField(controller: _daysController, decoration: const InputDecoration(labelText: 'Интервал полива (дни)'), keyboardType: TextInputType.number),
            const SizedBox(height: 20),
            ElevatedButton(onPressed: _submitData, child: const Text('Сохранить')),
          ],
        ),
      ),
    );
  }
}