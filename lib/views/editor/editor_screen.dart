// lib/views/editor/editor_screen.dart
import 'package:fable_editor/core/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../viewmodels/editor_viewmodel.dart';
import 'widgets/custom_text_field.dart';
import 'widgets/toolbar_widget.dart';

class EditorScreen extends StatelessWidget {
  const EditorScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            // Toolbar
            const ToolbarWidget(),
            
            // Editor Area
            Expanded(
              child: Consumer<EditorViewModel>(
                builder: (context, viewModel, child) {
                  if (viewModel.isLoading) {
                    return const Center(
                      child: CircularProgressIndicator(
                        color: AppTheme.accentGold,
                      ),
                    );
                  }
                  
                  if (viewModel.error != null) {
                    return Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(
                            Icons.error_outline,
                            color: Colors.red,
                            size: 48,
                          ),
                          const SizedBox(height: 16),
                          Text(
                            viewModel.error!,
                            style: const TextStyle(color: Colors.red),
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 16),
                          ElevatedButton(
                            onPressed: () => viewModel.clearError(),
                            child: const Text('Dismiss'),
                          ),
                        ],
                      ),
                    );
                  }
                  
                  return const CustomTextField();
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}