// lib/models/slide_model.dart
import 'package:flutter/material.dart';

class SlideModel {
  final String title;
  final String content;
  final SlideType type;
  final Color? backgroundColor;
  
  SlideModel({
    required this.title,
    required this.content,
    this.type = SlideType.content,
    this.backgroundColor,
  });
  
  factory SlideModel.fromMarkdown(String markdown) {
    final lines = markdown.trim().split('\n');
    String title = '';
    String content = markdown;
    
    // Extract title from first header
    for (var line in lines) {
      if (line.startsWith('#')) {
        title = line.replaceAll(RegExp(r'^#+\s*'), '');
        content = content.replaceFirst('$line\n', '');
        break;
      }
    }
    
    return SlideModel(
      title: title.isNotEmpty ? title : 'Untitled Slide',
      content: content.trim(),
      type: SlideType.content,
    );
  }
}

enum SlideType {
  title,
  content,
  code,
  image,
  quote,
}