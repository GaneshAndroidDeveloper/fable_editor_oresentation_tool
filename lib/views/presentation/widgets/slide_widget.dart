// lib/views/presentation/widgets/slide_widget.dart
import 'package:flutter/material.dart';
import '../../../models/slide_model.dart';
import '../../../services/markdown_service.dart';
import '../../../core/theme/app_theme.dart';

class SlideWidget extends StatelessWidget {
  final SlideModel slide;
  
  const SlideWidget({
    super.key,
    required this.slide,
  });
  
  @override
  Widget build(BuildContext context) {
    final markdownService = MarkdownService();
    
    return Container(
      margin: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppTheme.secondaryDark,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.3),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
        border: Border.all(
          color: AppTheme.accentGold.withOpacity(0.3),
          width: 2,
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(AppTheme.slidePadding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Slide title
            if (slide.title.isNotEmpty)
              Container(
                padding: const EdgeInsets.only(bottom: 16),
                decoration: const BoxDecoration(
                  border: Border(
                    bottom: BorderSide(
                      color: AppTheme.accentGold,
                      width: 2,
                    ),
                  ),
                ),
                child: Text(
                  slide.title,
                  style: const TextStyle(
                    fontSize: 32.0,
                    fontWeight: FontWeight.bold,
                    color: AppTheme.textPrimary,
                    fontFamily: 'Georgia',
                  ),
                ),
              ),
            
            const SizedBox(height: 24),
            
            // Slide content
            Expanded(
              child: SingleChildScrollView(
                child: RichText(
                  text: markdownService.parseMarkdownToTextSpan(slide.content),
                ),
              ),
            ),
            
            // Footer
            Container(
              padding: const EdgeInsets.only(top: 16),
              decoration: const BoxDecoration(
                border: Border(
                  top: BorderSide(
                    color: AppTheme.accentGold,
                    width: 1,
                  ),
                ),
              ),
              child: const Row(
                children: [
                  Icon(
                    Icons.auto_stories,
                    color: AppTheme.accentGold,
                    size: 16,
                  ),
                  SizedBox(width: 8),
                  Text(
                    'Fable Editor',
                    style: TextStyle(
                      color: AppTheme.textSecondary,
                      fontSize: 12.0,
                      fontFamily: 'Georgia',
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}