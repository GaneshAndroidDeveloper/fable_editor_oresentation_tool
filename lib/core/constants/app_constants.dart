// lib/core/constants/app_constants.dart
class AppConstants {
  static const String appName = 'Fable Editor';
  static const String fileExtension = '.md';
  static const String defaultFileName = 'untitled';
  static const String slideDelimiter = '---';
  static const double pageFlipDuration = 0.8; // seconds
  static const int maxSlideTitleLength = 50;
  
  // Markdown regex patterns
  static final RegExp headerPattern = RegExp(r'^#{1,6}\s.*$', multiLine: true);
  static final RegExp boldPattern = RegExp(r'\*\*(.*?)\*\*');
  static final RegExp italicPattern = RegExp(r'\*(.*?)\*');
  static final RegExp codeBlockPattern = RegExp(r'```[\s\S]*?```');
  static final RegExp inlineCodePattern = RegExp(r'`(.*?)`');
  static final RegExp listPattern = RegExp(r'^[\s]*[-*+]\s.*$', multiLine: true);
}