import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/absen_model.dart';

class AbsenProvider extends ChangeNotifier {
  List<AbsenModel> _history = [];
  bool _isLoading = false;
  String _todayStatus = 'Belum Absen';
  
  List<AbsenModel> get history => _history;
  bool get isLoading => _isLoading;
  String get todayStatus => _todayStatus;

  AbsenProvider() {
    _loadHistory();
  }

  void _loadHistory() {
    _history = [
      AbsenModel(
        id: 'ABS-001',
        userId: 'USR-001',
        userName: 'Karyawan GC',
        type: 'masuk',
        date: DateFormat('yyyy-MM-dd').format(DateTime.now()),
        time: '08:00',
        photo: '',
        latitude: -6.200000,
        longitude: 106.816666,
        locationName: 'Kantor Pusat',
        status: 'approved',
      ),
    ];

    final today = DateFormat('yyyy-MM-dd').format(DateTime.now());
    final todayAbsen = _history.where((a) => a.date == today).toList();
    
    if (todayAbsen.isEmpty) {
      _todayStatus = 'Belum Absen';
    } else {
      _todayStatus = 'Sudah Absen';
    }
    
    notifyListeners();
  }

  Future<bool> absenMasuk({
    required String photo,
    required double latitude,
    required double longitude,
    required String locationName,
  }) async {
    _isLoading = true;
    notifyListeners();

    await Future.delayed(const Duration(seconds: 2));

    final absen = AbsenModel(
      id: 'ABS-${DateTime.now().millisecondsSinceEpoch}',
      userId: 'USR-001',
      userName: 'Karyawan GC',
      type: 'masuk',
      date: DateFormat('yyyy-MM-dd').format(DateTime.now()),
      time: DateFormat('HH:mm').format(DateTime.now()),
      photo: photo,
      latitude: latitude,
      longitude: longitude,
      locationName: locationName,
      status: 'approved',
    );

    _history.insert(0, absen);
    _todayStatus = 'Sudah Absen';
    _isLoading = false;
    notifyListeners();
    return true;
  }

  Future<bool> absenPulang({
    required String photo,
    required double latitude,
    required double longitude,
    required String locationName,
  }) async {
    _isLoading = true;
    notifyListeners();

    await Future.delayed(const Duration(seconds: 2));

    final absen = AbsenModel(
      id: 'ABS-${DateTime.now().millisecondsSinceEpoch}',
      userId: 'USR-001',
      userName: 'Karyawan GC',
      type: 'pulang',
      date: DateFormat('yyyy-MM-dd').format(DateTime.now()),
      time: DateFormat('HH:mm').format(DateTime.now()),
      photo: photo,
      latitude: latitude,
      longitude: longitude,
      locationName: locationName,
      status: 'approved',
    );

    _history.insert(0, absen);
    _todayStatus = 'Sudah Pulang';
    _isLoading = false;
    notifyListeners();
    return true;
  }
}
