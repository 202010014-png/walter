import 'package:flutter/material.dart';
import '/backend/backend.dart';
import '/backend/schema/structs/index.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'flutter_flow/flutter_flow_util.dart';

class FFAppState extends ChangeNotifier {
  static FFAppState _instance = FFAppState._internal();

  factory FFAppState() {
    return _instance;
  }

  FFAppState._internal();

  static void reset() {
    _instance = FFAppState._internal();
  }

  Future initializePersistedState() async {}

  void update(VoidCallback callback) {
    callback();
    notifyListeners();
  }

  String _Busqueda = '';
  String get Busqueda => _Busqueda;
  set Busqueda(String value) {
    _Busqueda = value;
  }

  bool _MostrarSugerencias = false;
  bool get MostrarSugerencias => _MostrarSugerencias;
  set MostrarSugerencias(bool value) {
    _MostrarSugerencias = value;
  }
}
