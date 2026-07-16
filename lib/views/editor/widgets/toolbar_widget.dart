// lib/views/editor/widgets/toolbar_widget.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../viewmodels/editor_viewmodel.dart';
import '../../../viewmodels/presentation_viewmodel.dart';
import '../../../core/theme/app_theme.dart';
import '../../presentation/presentation_screen.dart';
import '../../file_browser/file_browser_screen.dart';

class ToolbarWidget extends StatelessWidget {
  const ToolbarWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: AppTheme.toolbarHeight,
      decoration: const BoxDecoration(
        color: AppTheme.secondaryDark,
        border: Border(
          bottom: BorderSide(
            color: AppTheme.accentGold,
            width: 1.0,
          ),
        ),
      ),
      child: Row(
        children: [
          // File operations
          IconButton(
            icon: const Icon(Icons.folder_open, color: AppTheme.textPrimary),
            onPressed: () async {
              final result = await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const FileBrowserScreen(),
                ),
              );
              if (result != null && result is String) {
                context.read<EditorViewModel>().openDocument(result);
              }
            },
            tooltip: 'Open File',
          ),
          
          IconButton(
            icon: const Icon(Icons.save, color: AppTheme.textPrimary),
            onPressed: () => context.read<EditorViewModel>().saveDocument(),
            tooltip: 'Save',
          ),
          
          IconButton(
            icon: const Icon(Icons.add, color: AppTheme.textPrimary),
            onPressed: () => context.read<EditorViewModel>().createNewDocument(),
            tooltip: 'New Document',
          ),
          
          const Spacer(),
          
          // Document info
          Consumer<EditorViewModel>(
            builder: (context, viewModel, child) {
              return Text(
                viewModel.currentDocument?.fileName ?? 'Untitled',
                style: const TextStyle(
                  color: AppTheme.textSecondary,
                  fontSize: 14.0,
                  fontFamily: 'Georgia',
                ),
              );
            },
          ),
          
          const SizedBox(width: 16),
          
          if (context.watch<EditorViewModel>().isModified)
            Container(
              width: 8,
              height: 8,
              decoration: const BoxDecoration(
                color: AppTheme.accentGold,
                shape: BoxShape.circle,
              ),
            ),
          
          const Spacer(),
          
          // Presentation button
          Container(
            margin: const EdgeInsets.only(right: 8),
            decoration: BoxDecoration(
              border: Border.all(color: AppTheme.accentGold),
              borderRadius: BorderRadius.circular(8),
            ),
            child: TextButton.icon(
              onPressed: () {
                final content = context.read<EditorViewModel>().textController.text;
                context.read<PresentationViewModel>().preparePresentation(content);
                
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const PresentationScreen(),
                  ),
                );
              },
              icon: const Icon(
                Icons.slideshow,
                color: AppTheme.accentGold,
                size: 20,
              ),
              label: const Text(
                'Present',
                style: TextStyle(
                  color: AppTheme.accentGold,
                  fontSize: 14.0,
                  fontFamily: 'Georgia',
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}