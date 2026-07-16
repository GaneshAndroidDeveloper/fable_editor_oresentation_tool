// lib/models/document_model.dart
class DocumentModel {
  final String fileName;
  final String content;
  final DateTime lastModified;
  final String? filePath;
  
  DocumentModel({
    required this.fileName,
    required this.content,
    required this.lastModified,
    this.filePath,
  });
  
  DocumentModel copyWith({
    String? fileName,
    String? content,
    DateTime? lastModified,
    String? filePath,
  }) {
    return DocumentModel(
      fileName: fileName ?? this.fileName,
      content: content ?? this.content,
      lastModified: lastModified ?? this.lastModified,
      filePath: filePath ?? this.filePath,
    );
  }
  
  Map<String, dynamic> toJson() => {
    'fileName': fileName,
    'content': content,
    'lastModified': lastModified.toIso8601String(),
    'filePath': filePath,
  };
  
  factory DocumentModel.fromJson(Map<String, dynamic> json) => DocumentModel(
    fileName: json['fileName'],
    content: json['content'],
    lastModified: DateTime.parse(json['lastModified']),
    filePath: json['filePath'],
  );
}