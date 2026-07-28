import 'dart:convert';
import 'package:flutter/material.dart';
import '../core/storage_service.dart';
import 'models.dart';

class InventoryController extends ChangeNotifier {
  InventoryController(this._storage);

  final StorageService _storage;

  static const _roomsKey = 'rooms';
  static const _itemsKey = 'items';
  static const _darkModeKey = 'dark_mode';
  static const _onboardingKey = 'onboarding_completed';
  static const _currencyKey = 'currency';

  List<RoomModel> rooms = [];
  List<ItemModel> items = [];
  bool darkMode = false;
  bool onboardingCompleted = false;
  String currency = 'EGP';

  ThemeMode get themeMode => darkMode ? ThemeMode.dark : ThemeMode.light;

  int get totalItems =>
      items.fold<int>(0, (sum, item) => sum + item.quantity);

  double get totalValue =>
      items.fold<double>(0, (sum, item) => sum + item.totalValue);

  Future<void> load() async {
    darkMode = _storage.getBool(_darkModeKey);
    onboardingCompleted = _storage.getBool(_onboardingKey);
    currency = _storage.getString(_currencyKey) ?? 'EGP';

    final roomsRaw = _storage.getString(_roomsKey);
    final itemsRaw = _storage.getString(_itemsKey);

    if (roomsRaw != null) {
      rooms = (jsonDecode(roomsRaw) as List)
          .map((e) => RoomModel.fromJson(Map<String, dynamic>.from(e)))
          .toList();
    }

    if (itemsRaw != null) {
      items = (jsonDecode(itemsRaw) as List)
          .map((e) => ItemModel.fromJson(Map<String, dynamic>.from(e)))
          .toList();
    }

    if (rooms.isEmpty) {
      rooms = _defaultRooms();
      await _saveRooms();
    }
    notifyListeners();
  }

  List<RoomModel> _defaultRooms() => const [
        RoomModel(
          id: 'living-room',
          name: 'Living Room',
          iconCodePoint: 0xe1d9,
          colorValue: 0xFF0E6F79,
        ),
        RoomModel(
          id: 'kitchen',
          name: 'Kitchen',
          iconCodePoint: 0xf0604,
          colorValue: 0xFFE07A5F,
        ),
        RoomModel(
          id: 'bedroom',
          name: 'Bedroom',
          iconCodePoint: 0xefdf,
          colorValue: 0xFF6C63A8,
        ),
      ];

  List<ItemModel> itemsForRoom(String roomId) =>
      items.where((item) => item.roomId == roomId).toList();

  RoomModel? roomById(String id) {
    for (final room in rooms) {
      if (room.id == id) return room;
    }
    return null;
  }

  Future<void> completeOnboarding() async {
    onboardingCompleted = true;
    await _storage.setBool(_onboardingKey, true);
    notifyListeners();
  }

  Future<void> setDarkMode(bool value) async {
    darkMode = value;
    await _storage.setBool(_darkModeKey, value);
    notifyListeners();
  }

  Future<void> setCurrency(String value) async {
    currency = value;
    await _storage.setString(_currencyKey, value);
    notifyListeners();
  }

  Future<void> addRoom(RoomModel room) async {
    rooms = [...rooms, room];
    await _saveRooms();
    notifyListeners();
  }

  Future<void> updateRoom(RoomModel room) async {
    rooms = rooms.map((r) => r.id == room.id ? room : r).toList();
    await _saveRooms();
    notifyListeners();
  }

  Future<void> deleteRoom(String roomId) async {
    rooms = rooms.where((r) => r.id != roomId).toList();
    items = items.where((i) => i.roomId != roomId).toList();
    await Future.wait([_saveRooms(), _saveItems()]);
    notifyListeners();
  }

  Future<void> addItem(ItemModel item) async {
    items = [item, ...items];
    await _saveItems();
    notifyListeners();
  }

  Future<void> updateItem(ItemModel item) async {
    items = items.map((i) => i.id == item.id ? item : i).toList();
    await _saveItems();
    notifyListeners();
  }

  Future<void> deleteItem(String id) async {
    items = items.where((i) => i.id != id).toList();
    await _saveItems();
    notifyListeners();
  }

  Future<void> toggleFavorite(ItemModel item) async {
    await updateItem(item.copyWith(isFavorite: !item.isFavorite));
  }

  Future<void> deleteAllData() async {
    await _storage.clear();
    rooms = _defaultRooms();
    items = [];
    darkMode = false;
    onboardingCompleted = true;
    currency = 'EGP';
    await Future.wait([
      _saveRooms(),
      _saveItems(),
      _storage.setBool(_onboardingKey, true),
    ]);
    notifyListeners();
  }

  Future<void> _saveRooms() =>
      _storage.setString(_roomsKey, jsonEncode(rooms.map((e) => e.toJson()).toList()));

  Future<void> _saveItems() =>
      _storage.setString(_itemsKey, jsonEncode(items.map((e) => e.toJson()).toList()));
}
