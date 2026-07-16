// lib/services/file_service.dart
import 'dart:io';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as path;
import '../core/constants/app_constants.dart';

class FileService {
  Future<String> get _localPath async {
    final directory = await getApplicationDocumentsDirectory();
    final fableDir = Directory(path.join(directory.path, 'FableEditor'));
    
    if (!await fableDir.exists()) {
      await fableDir.create(recursive: true);
    }
    
    return fableDir.path;
  }
  
  Future<File> _getFile(String fileName) async {
    final dirPath = await _localPath;
    return File(path.join(dirPath, '$fileName${AppConstants.fileExtension}'));
  }
  
  Future<String> readFile(String fileName) async {
    try {
      final file = await _getFile(fileName);
      if (await file.exists()) {
        return await file.readAsString();
      }
      return '';
    } catch (e) {
      throw Exception('Error reading file: $e');
    }
  }
  
  Future<void> writeFile(String fileName, String content) async {
    try {
      final file = await _getFile(fileName);
      await file.writeAsString(content);
    } catch (e) {
      throw Exception('Error writing file: $e');
    }
  }
  
  Future<void> deleteFile(String fileName) async {
    try {
      final file = await _getFile(fileName);
      if (await file.exists()) {
        await file.delete();
      }
    } catch (e) {
      throw Exception('Error deleting file: $e');
    }
  }
  
  Future<List<String>> listFiles() async {
    try {
      final dirPath = await _localPath;
      final directory = Directory(dirPath);
      final files = await directory.list().toList();
      
      return files
          .whereType<File>()
          .where((file) => file.path.endsWith(AppConstants.fileExtension))
          .map((file) => path.basenameWithoutExtension(file.path))
          .toList();
    } catch (e) {
      throw Exception('Error listing files: $e');
    }
  }
  
  Future<bool> fileExists(String fileName) async {
    final file = await _getFile(fileName);
    return await file.exists();
  }
}