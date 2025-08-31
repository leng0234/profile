import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:introduction_screen/introduction_screen.dart';
import 'package:galleria_app/screen/home_screen.dart';

class IntroScreen extends StatelessWidget {
  IntroScreen({super.key});

  final List<PageViewModel> pages = [
    PageViewModel(
      title: 'Hello, Welcome to Galleria App',
      body: 'Greetings! This is the first page of the introduction.',
      image: Image.network(
        'https://plus.unsplash.com/premium_photo-1658506671316-0b293df7c72b?q=80&w=1170&auto=format&fit=crop&ixlib=rb-4.1.0',
      ),
      decoration: PageDecoration(
        titleTextStyle: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
      ),
    ),
    PageViewModel(
      title: 'Here you can add your photos to the gallery',
      body: 'or any memory you want to keep.',
      image: Image.network(
        'https://images.unsplash.com/photo-1506744038136-46273834b3fb?q=80&w=1170&auto=format&fit=crop&ixlib=rb-4.1.0',
      ),
      decoration: PageDecoration(
        titleTextStyle: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
      ),
    ),
    PageViewModel(
      title: 'Hope you enjoy using the app!',
      body: ':D',
      image: Image.network(
        'https://images.unsplash.com/photo-1500534623283-312aade485b7?q=80&w=1170&auto=format&fit=crop&ixlib=rb-4.1.0',
      ),
      decoration: PageDecoration(
        titleTextStyle: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
      ),
    ),
  ];

  Future<void> onDone(BuildContext context) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('ON_BOARDING', false);
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const HomeScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Introduction Screen'),
        centerTitle: true,
      ),
      body: IntroductionScreen(
        pages: pages,
        dotsDecorator: DotsDecorator(
          size: Size(15, 15),
          color: Colors.blue,
          activeSize: Size.square(20),
          activeColor: Colors.red,
        ),
        showDoneButton: true,
        done: Text('Done'),

        showSkipButton: true,
        skip: Text('Skip'),

        showNextButton: true,
        next: Icon(Icons.arrow_forward, size: 20),

        onDone: () => onDone(context),
        curve: Curves.bounceOut,
      ),
    );
  }
}
