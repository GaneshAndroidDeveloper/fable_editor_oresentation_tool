// lib/app.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'core/theme/theme_manager.dart';
import 'viewmodels/editor_viewmodel.dart';
import 'viewmodels/presentation_viewmodel.dart';
import 'services/file_service.dart';
import 'services/markdown_service.dart';
import 'views/editor/editor_screen.dart';

class FableEditorApp extends StatelessWidget {
  const FableEditorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ThemeManager()),
        Provider(create: (_) => FileService()),
        Provider(create: (_) => MarkdownService()),
        ChangeNotifierProxyProvider<FileService, EditorViewModel>(
          create: (context) => EditorViewModel(
            context.read<FileService>(),
            context.read<MarkdownService>(),
          ),
          update: (context, fileService, previous) =>
              previous!..updateServices(fileService, context.read<MarkdownService>()),
        ),
        ChangeNotifierProxyProvider<MarkdownService, PresentationViewModel>(
          create: (context) => PresentationViewModel(
            context.read<MarkdownService>(),
          ),
          update: (context, markdownService, previous) =>
              previous!..updateService(markdownService),
        ),
      ],
      child: Consumer<ThemeManager>(
        builder: (context, themeManager, child) {
          return MediaQuery(
            // Force scale factor to 1.0 - ignore system settings
            data: MediaQuery.of(context).copyWith(
              textScaleFactor: 1.0,
              boldText: false,
            ),
            child: MaterialApp(
              title: 'Fable Editor',
              debugShowCheckedModeBanner: false,
              theme: themeManager.currentTheme,
              home: const EditorScreen(),
              builder: (context, child) {
                // Force specific text scaling
                return MediaQuery(
                  data: MediaQuery.of(context).copyWith(
                    textScaleFactor: 1.0,
                  ),
                  child: child!,
                );
              },
            ),
          );
        },
      ),
    );
  }
}