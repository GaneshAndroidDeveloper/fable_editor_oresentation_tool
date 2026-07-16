// lib/services/markdown_service.dart
import 'package:fable_editor/core/theme/app_theme.dart';
import 'package:flutter/material.dart';
import '../core/constants/app_constants.dart';
import '../models/slide_model.dart';

class MarkdownService {
  List<SlideModel> parseSlides(String markdownContent) {
    if (markdownContent.isEmpty) {
      return [SlideModel(title: 'Empty Document', content: '')];
    }
    
    // Split content by delimiter
    final slides = markdownContent.split(AppConstants.slideDelimiter);
    
    return slides
        .map((slide) => SlideModel.fromMarkdown(slide.trim()))
        .where((slide) => slide.content.isNotEmpty || slide.title.isNotEmpty)
        .toList();
  }
  
  TextSpan parseMarkdownToTextSpan(String text) {
    final spans = <TextSpan>[];
    final lines = text.split('\n');
    
    for (int i = 0; i < lines.length; i++) {
      final line = lines[i];
      
      if (line.startsWith('# ')) {
        spans.add(_createHeaderSpan(line.substring(2), 28.0));
      } else if (line.startsWith('## ')) {
        spans.add(_createHeaderSpan(line.substring(3), 24.0));
      } else if (line.startsWith('### ')) {
        spans.add(_createHeaderSpan(line.substring(4), 20.0));
      } else if (line.startsWith('```')) {
        spans.add(_createCodeBlockSpan(lines, i));
        i += _getCodeBlockLength(lines, i) - 1;
      } else if (line.trim().isEmpty) {
        spans.add(const TextSpan(text: '\n'));
      } else {
        spans.add(_parseInlineMarkdown(line));
      }
      
      if (i < lines.length - 1) {
        spans.add(const TextSpan(text: '\n'));
      }
    }
    
    return TextSpan(children: spans);
  }
  
  TextSpan _createHeaderSpan(String text, double fontSize) {
    return TextSpan(
      text: '$text\n',
      style: TextStyle(
        fontSize: fontSize,
        fontWeight: FontWeight.bold,
        color: AppTheme.textPrimary,
        fontFamily: 'Georgia',
        height: 1.4,
      ),
    );
  }
  
  TextSpan _createCodeBlockSpan(List<String> lines, int startIndex) {
    final codeLines = <String>[];
    int i = startIndex + 1;
    
    while (i < lines.length && !lines[i].startsWith('```')) {
      codeLines.add(lines[i]);
      i++;
    }
    
    return TextSpan(
      text: '${codeLines.join('\n')}\n',
      style: const TextStyle(
        fontSize: 14.0,
        fontFamily: 'Courier New',
        color: AppTheme.accentGold,
        backgroundColor: AppTheme.codeBackground,
        height: 1.5,
      ),
    );
  }
  
  int _getCodeBlockLength(List<String> lines, int startIndex) {
    int length = 1;
    for (int i = startIndex + 1; i < lines.length; i++) {
      length++;
      if (lines[i].startsWith('```')) break;
    }
    return length;
  }
  
  TextSpan _parseInlineMarkdown(String text) {
    final children = <TextSpan>[];
    final boldRegex = RegExp(r'\*\*(.*?)\*\*');
    final italicRegex = RegExp(r'\*(.*?)\*');
    final codeRegex = RegExp(r'`(.*?)`');
    
    int lastEnd = 0;
    final matches = <RegExpMatch>[];
    
    matches.addAll(boldRegex.allMatches(text));
    matches.addAll(italicRegex.allMatches(text));
    matches.addAll(codeRegex.allMatches(text));
    matches.sort((a, b) => a.start.compareTo(b.start));
    
    for (final match in matches) {
      if (match.start > lastEnd) {
        children.add(TextSpan(
          text: text.substring(lastEnd, match.start),
          style: const TextStyle(
            fontSize: 16.0,
            color: AppTheme.textPrimary,
            fontFamily: 'Georgia',
          ),
        ));
      }
      
      final matchText = match.group(1) ?? '';
      TextStyle style;
      
      if (text.substring(match.start, match.end).startsWith('**')) {
        style = const TextStyle(
          fontSize: 16.0,
          fontWeight: FontWeight.bold,
          color: AppTheme.textPrimary,
          fontFamily: 'Georgia',
        );
      } else if (text.substring(match.start, match.end).startsWith('`')) {
        style = const TextStyle(
          fontSize: 14.0,
          fontFamily: 'Courier New',
          color: AppTheme.accentGold,
          backgroundColor: AppTheme.codeBackground,
        );
      } else {
        style = const TextStyle(
          fontSize: 16.0,
          fontStyle: FontStyle.italic,
          color: AppTheme.textPrimary,
          fontFamily: 'Georgia',
        );
      }
      
      children.add(TextSpan(text: matchText, style: style));
      lastEnd = match.end;
    }
    
    if (lastEnd < text.length) {
      children.add(TextSpan(
        text: text.substring(lastEnd),
        style: const TextStyle(
          fontSize: 16.0,
          color: AppTheme.textPrimary,
          fontFamily: 'Georgia',
        ),
      ));
    }
    
    return TextSpan(children: children);
  }
}