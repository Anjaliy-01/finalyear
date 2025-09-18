// File: lib/services/file_storage.dart

import 'dart:io';
import 'dart:typed_data'; // A core Dart library for working with raw byte data.
import 'package:flutter/services.dart' show rootBundle;
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as path; // A utility library for handling file paths.

// This service handles all file management operations, like saving lessons locally.
class FileStorageService {
  // Method to get the app's local storage directory.
  Future<String> get _localPath async {
    final directory = await getApplicationDocumentsDirectory();
    return directory.path;
  }

  // Method to check if a file exists.
  Future<bool> fileExists(String filePath) async {
    final file = File(filePath);
    return await file.exists();
  }

  // Method to save a file from the project's assets to the local device storage.
  Future<String> saveFileFromAsset({required String assetPath, required String fileName}) async {
    try {
      // Get the local app directory path.
      final path = await _localPath;
      final file = File('$path/$fileName');

      // Check if the file already exists.
      if (await file.exists()) {
        print('File already exists: ${file.path}');
        return file.path; // Return the existing file path.
      }

      // Load the asset as a byte data.
      final byteData = await rootBundle.load(assetPath);
      // Create a file and write the asset bytes to it.
      await file.writeAsBytes(byteData.buffer.asUint8List());

      print('File saved to: ${file.path}');
      return file.path;
    } catch (e) {
      print('Error saving file: $e');
      return '';
    }
  }

  // Method to read a file from a given path and return its content as bytes.
  Future<Uint8List> readFileAsBytes(String filePath) async {
    final file = File(filePath);
    return await file.readAsBytes();
  }

  // Method to save bytes to a new file in local storage and returns the new file path.
  Future<String> saveFileFromBytes({required Uint8List bytes, required String fileName}) async {
    final directory = await getApplicationDocumentsDirectory();
    final newPath = path.join(directory.path, fileName);
    final file = File(newPath);
    await file.writeAsBytes(bytes);
    return newPath;
  }
}