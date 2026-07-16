// lib/viewmodels/editor_viewmodel.dart
import 'package:flutter/material.dart';
import '../models/document_model.dart';
import '../services/file_service.dart';
import '../services/markdown_service.dart';

class EditorViewModel extends ChangeNotifier {
  final FileService _fileService;
  final MarkdownService _markdownService;
  
  DocumentModel? _currentDocument;
  bool _isModified = false;
  bool _isLoading = false;
  String? _error;
  
  EditorViewModel(this._fileService, this._markdownService);
  
  DocumentModel? get currentDocument => _currentDocument;
  bool get isModified => _isModified;
  bool get isLoading => _isLoading;
  String? get error => _error;
  TextEditingController textController = TextEditingController();
  
  void updateServices(FileService fileService, MarkdownService markdownService) {
    // Services updated if needed
  }
  
  Future<void> createNewDocument() async {
    _currentDocument = DocumentModel(
      fileName: 'Untitled',
      content: '',
      lastModified: DateTime.now(),
    );
    textController.clear();
    _isModified = false;
    _error = null;
    notifyListeners();
  }
  
  Future<void> openDocument(String fileName) async {
    try {
      _isLoading = true;
      notifyListeners();
      
      final content = await _fileService.readFile(fileName);
      
      _currentDocument = DocumentModel(
        fileName: fileName,
        content: content,
        lastModified: DateTime.now(),
      );
      
      textController.text = content;
      _isModified = false;
      _error = null;
    } catch (e) {
      _error = 'Failed to open document: $e';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
  
  Future<void> saveDocument() async {
    if (_currentDocument == null) return;
    
    try {
      _isLoading = true;
      notifyListeners();
      
      final content = textController.text;
      await _fileService.writeFile(_currentDocument!.fileName, content);
      
      _currentDocument = _currentDocument!.copyWith(
        content: content,
        lastModified: DateTime.now(),
      );
      
      _isModified = false;
      _error = null;
    } catch (e) {
      _error = 'Failed to save document: $e';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
  
  Future<void> saveDocumentAs(String newFileName) async {
    if (_currentDocument == null) return;
    
    try {
      _isLoading = true;
      notifyListeners();
      
      final content = textController.text;
      
      // Delete old file if exists
      if (_currentDocument!.filePath != null) {
        await _fileService.deleteFile(_currentDocument!.fileName);
      }
      
      await _fileService.writeFile(newFileName, content);
      
      _currentDocument = DocumentModel(
        fileName: newFileName,
        content: content,
        lastModified: DateTime.now(),
      );
      
      _isModified = false;
      _error = null;
    } catch (e) {
      _error = 'Failed to save document: $e';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
  
  void onTextChanged(String text) {
    _isModified = true;
    notifyListeners();
  }
  
  void clearError() {
    _error = null;
    notifyListeners();
  }
}