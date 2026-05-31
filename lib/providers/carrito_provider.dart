import 'package:flutter/material.dart';
import '../models/servicio_model.dart';

class CarritoProvider with ChangeNotifier {
  final List<ServicioModel> _items = [];

  List<ServicioModel> get items => _items;

  void agregarAlCarrito(ServicioModel servicio) {
    _items.add(servicio);
    notifyListeners();
  }

  void eliminarDelCarrito(ServicioModel servicio) {
    _items.remove(servicio);
    notifyListeners();
  }

  void vaciarCarrito() {
    _items.clear();
    notifyListeners();
  }

  double get total => _items.fold(0, (sum, item) => sum + item.precio);
}