// lib/viewmodels/presentation_viewmodel.dart
import 'package:flutter/material.dart';
import '../models/slide_model.dart';
import '../services/markdown_service.dart';

class PresentationViewModel extends ChangeNotifier {
  final MarkdownService _markdownService;
  
  List<SlideModel> _slides = [];
  int _currentSlideIndex = 0;
  bool _isPresenting = false;
  PageController? _pageController;
  
  PresentationViewModel(this._markdownService);
  
  List<SlideModel> get slides => _slides;
  int get currentSlideIndex => _currentSlideIndex;
  bool get isPresenting => _isPresenting;
  SlideModel? get currentSlide => 
      _slides.isNotEmpty ? _slides[_currentSlideIndex] : null;
  PageController? get pageController => _pageController;
  
  void updateService(MarkdownService markdownService) {
    // Service updated if needed
  }
  
  void preparePresentation(String markdownContent) {
    _slides = _markdownService.parseSlides(markdownContent);
    _currentSlideIndex = 0;
    _pageController = PageController(initialPage: 0);
    notifyListeners();
  }
  
  void startPresentation() {
    _isPresenting = true;
    notifyListeners();
  }
  
  void stopPresentation() {
    _isPresenting = false;
    notifyListeners();
  }
  
  void nextSlide() {
    if (_currentSlideIndex < _slides.length - 1) {
      _currentSlideIndex++;
      _pageController?.animateToPage(
        _currentSlideIndex,
        duration: const Duration(milliseconds: 800),
        curve: Curves.easeInOut,
      );
      notifyListeners();
    }
  }
  
  void previousSlide() {
    if (_currentSlideIndex > 0) {
      _currentSlideIndex--;
      _pageController?.animateToPage(
        _currentSlideIndex,
        duration: const Duration(milliseconds: 800),
        curve: Curves.easeInOut,
      );
      notifyListeners();
    }
  }
  
  void goToSlide(int index) {
    if (index >= 0 && index < _slides.length) {
      _currentSlideIndex = index;
      _pageController?.animateToPage(
        index,
        duration: const Duration(milliseconds: 800),
        curve: Curves.easeInOut,
      );
      notifyListeners();
    }
  }
  
  @override
  void dispose() {
    _pageController?.dispose();
    super.dispose();
  }
}