// lib/views/editor/widgets/custom_text_field.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../viewmodels/editor_viewmodel.dart';
import '../../../services/markdown_service.dart';
import '../../../core/theme/app_theme.dart';

class CustomTextField extends StatefulWidget {
  const CustomTextField({super.key});

  @override
  State<CustomTextField> createState() => _CustomTextFieldState();
}

class _CustomTextFieldState extends State<CustomTextField> {
  @override
  Widget build(BuildContext context) {
    return Consumer<EditorViewModel>(
      builder: (context, viewModel, child) {
        return Container(
          color: AppTheme.primaryDark,
          child: Stack(
            children: [
              // WYSIWYG Preview Layer
              if (viewModel.textController.text.isNotEmpty)
                Positioned.fill(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(20),
                    child: RichText(
                      text: context.read<MarkdownService>().parseMarkdownToTextSpan(
                        viewModel.textController.text,
                      ),
                    ),
                  ),
                ),
              
              // Transparent TextField for editing
              TextField(
                controller: viewModel.textController,
                onChanged: viewModel.onTextChanged,
                maxLines: null,
                expands: true,
                style: const TextStyle(
                  fontSize: 16.0,
                  color: Colors.transparent,
                  fontFamily: 'Georgia',
                  height: 1.6,
                ),
                cursorColor: AppTheme.accentGold,
                cursorWidth: 3.0,
                decoration: const InputDecoration(
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.all(20),
                  hintText: 'Start writing your story...\n\nUse Markdown for formatting:\n# Heading 1\n## Heading 2\n**Bold** *Italic*\n```code block```\n\nUse --- to create slide breaks',
                  hintStyle: TextStyle(
                    color: Colors.white24,
                    fontSize: 16.0,
                    fontFamily: 'Georgia',
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}