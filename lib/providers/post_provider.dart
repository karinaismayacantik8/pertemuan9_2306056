import 'package:flutter/material.dart';
import 'package:pertemuan9_2306056/services/post_service.dart';
import '../models/post_model.dart';

class PostProvider extends ChangeNotifier {
  List<PostModel> posts = [];

  bool isLoading = false;
  String errorMessage = '';

  Future<void> getPost() async {
    try {
      isLoading = true;
      notifyListeners();
      posts = await PostService.getPosts();
    } catch (e) {
      errorMessage = e.toString();
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}