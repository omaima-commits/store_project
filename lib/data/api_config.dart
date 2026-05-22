import 'dart:math';
import 'package:flutter/material.dart';

class ApiConfig {
  // Update this to your actual API URL
  // For Android Emulator, 10.0.2.2 points to host machine localhost
  static const String baseUrl = 'http://localhost:5022/api';

  static const String categoriesEndpoint = '$baseUrl/Categories';
  static const String productsEndpoint = '$baseUrl/Product';

  // Helper to get a random asset image for fallback
  static String getRandomPlaceholder() {
    final random = Random();
    int imageNumber = random.nextInt(13) + 1; // images 1 to 13
    return 'assets/images/$imageNumber.png';
  }

  // Widget to handle image loading with fallback
  static Widget buildImage(
    String? imageUrl, {
    double? width,
    double? height,
    BoxFit fit = BoxFit.cover,
  }) {
    if (imageUrl == null || imageUrl.isEmpty) {
      return Image.asset(
        getRandomPlaceholder(),
        width: width,
        height: height,
        fit: fit,
      );
    }

    return Image.network(
      imageUrl,
      width: width,
      height: height,
      fit: fit,
      errorBuilder: (context, error, stackTrace) {
        return Image.asset(
          getRandomPlaceholder(),
          width: width,
          height: height,
          fit: fit,
        );
      },
    );
  }
}
