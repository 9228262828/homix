import 'package:flutter/material.dart';
import 'app.dart';
import 'core/storage_service.dart';
import 'data/inventory_controller.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final storage = StorageService();
  await storage.init();

  final controller = InventoryController(storage);
  await controller.load();

  runApp(HomixApp(controller: controller));
}
