// lib/views/presentation/presentation_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../viewmodels/presentation_viewmodel.dart';
import '../../core/theme/app_theme.dart';
import 'widgets/slide_widget.dart';

class PresentationScreen extends StatelessWidget {
  const PresentationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.primaryDark,
      body: Consumer<PresentationViewModel>(
        builder: (context, viewModel, child) {
          if (viewModel.slides.isEmpty) {
            return const Center(
              child: Text(
                'No slides to display.\nUse --- to separate slides in your document.',
                style: TextStyle(
                  color: AppTheme.textSecondary,
                  fontSize: 18.0,
                  fontFamily: 'Georgia',
                ),
                textAlign: TextAlign.center,
              ),
            );
          }
          
          return Stack(
            children: [
              // Slides
              PageView.builder(
                controller: viewModel.pageController,
                itemCount: viewModel.slides.length,
                onPageChanged: (index) {
                  // Update current slide index
                  viewModel.goToSlide(index);
                },
                itemBuilder: (context, index) {
                  return SlideWidget(slide: viewModel.slides[index]);
                },
              ),
              
              // Navigation controls
              Positioned(
                bottom: 32,
                left: 0,
                right: 0,
                child: Center(
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 10,
                    ),
                    decoration: BoxDecoration(
                      color: AppTheme.secondaryDark.withOpacity(0.9),
                      borderRadius: BorderRadius.circular(30),
                      border: Border.all(color: AppTheme.accentGold),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: const Icon(
                            Icons.arrow_back,
                            color: AppTheme.textPrimary,
                          ),
                          onPressed: viewModel.currentSlideIndex > 0
                              ? () => viewModel.previousSlide()
                              : null,
                        ),
                        
                        Text(
                          '${viewModel.currentSlideIndex + 1} / ${viewModel.slides.length}',
                          style: const TextStyle(
                            color: AppTheme.textPrimary,
                            fontSize: 16.0,
                            fontFamily: 'Georgia',
                          ),
                        ),
                        
                        IconButton(
                          icon: const Icon(
                            Icons.arrow_forward,
                            color: AppTheme.textPrimary,
                          ),
                          onPressed: viewModel.currentSlideIndex < viewModel.slides.length - 1
                              ? () => viewModel.nextSlide()
                              : null,
                        ),
                        
                        const SizedBox(width: 16),
                        
                        IconButton(
                          icon: const Icon(
                            Icons.close,
                            color: AppTheme.accentGold,
                          ),
                          onPressed: () => Navigator.pop(context),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              
              // Slide counter (top right)
              Positioned(
                top: 16,
                right: 16,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    // ignore: deprecated_member_use
                    color: AppTheme.secondaryDark.withOpacity(0.8),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    'Slide ${viewModel.currentSlideIndex + 1}',
                    style: const TextStyle(
                      color: AppTheme.textSecondary,
                      fontSize: 12.0,
                      fontFamily: 'Georgia',
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}