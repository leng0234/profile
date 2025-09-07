import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:introduction_screen/introduction_screen.dart';
import 'package:galleria_app/screen/home_screen.dart';

class IntroScreen extends StatelessWidget {
  const IntroScreen({super.key});

  static const _pageDecoration = PageDecoration(
    titleTextStyle: TextStyle(
      fontSize: 32,
      fontWeight: FontWeight.w700,
      color: Color(0xFF2D3748),
    ),
    bodyTextStyle: TextStyle(
      fontSize: 18,
      color: Color(0xFF4A5568),
      height: 1.5,
    ),
    contentMargin: EdgeInsets.symmetric(horizontal: 24),
    titlePadding: EdgeInsets.only(top: 40, bottom: 16),
  );

  static Widget _buildImage(String url) {
    return Container(
      height: 300,
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24),
        child: Image.network(
          url,
          fit: BoxFit.cover,
          loadingBuilder: (context, child, loadingProgress) {
            if (loadingProgress == null) return child;
            return Container(
              height: 300,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(24),
                color: Colors.grey.shade200,
              ),
              child: const Center(
                child: CircularProgressIndicator(strokeWidth: 2),
              ),
            );
          },
        ),
      ),
    );
  }

  Future<void> onDone(BuildContext context) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('ON_BOARDING', false);

    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (context) => const HomeScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      PageViewModel(
        title: 'Welcome to Galleria',
        body: 'Your personal space for capturing and preserving life\'s most precious moments',
        image: _buildImage(
          'https://media.istockphoto.com/id/583809524/photo/alberta-wilderness-near-banff.webp?b=1&s=612x612&w=0&k=20&c=-7tro3UbbvFxXEXlOIZNH7i_C4QQ1LI3jTsPnfi2mNU=',
        ),
        decoration: _pageDecoration,
      ),
      PageViewModel(
        title: 'Organize & Share',
        body: 'Create beautiful galleries and share your memories with loved ones effortlessly',
        image: _buildImage(
          'https://images.unsplash.com/photo-1506744038136-46273834b3fb?q=80&w=1170&auto=format&fit=crop&ixlib=rb-4.1.0',
        ),
        decoration: _pageDecoration,
      ),
      PageViewModel(
        title: 'Start Your Journey',
        body: 'Ready to transform how you preserve and share your memories?',
        image: _buildImage(
          'https://images.unsplash.com/photo-1500534623283-312aade485b7?q=80&w=1170&auto=format&fit=crop&ixlib=rb-4.1.0',
        ),
        decoration: _pageDecoration,
      ),
    ];

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: IntroductionScreen(
          pages: pages,
          dotsDecorator: DotsDecorator(
            size: const Size(12, 12),
            color: const Color(0xFFE2E8F0),
            activeSize: const Size(32, 12),
            activeColor: const Color(0xFF6366F1),
            activeShape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          showDoneButton: true,
          done: const Text(
            'Get Started',
            style: TextStyle(
              color: Colors.purple,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          showSkipButton: true,
          skip: const Text('Skip'),
          next: const Icon(Icons.arrow_forward_ios),
          onDone: () async => await onDone(context),
          curve: Curves.easeInOutCubic,
          controlsMargin: const EdgeInsets.all(24),
          controlsPadding: const EdgeInsets.symmetric(vertical: 16),
        ),
      ),
    );
  }
}
