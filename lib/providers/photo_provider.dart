import 'package:flutter/material.dart';
import 'package:pertemuan9_2306056/services/photo_service.dart';
import '../models/photo_model.dart';

class PhotoProvider extends ChangeNotifier {
  List<PhotoModel> photos = [];

  bool isLoading = false;
  String errorMessage = '';

  Future<void> getPhotos() async {
    try {
      isLoading = true;
      notifyListeners();
      photos = await PhotoService.getPhotos();
    } catch (e) {
      errorMessage = e.toString();
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}