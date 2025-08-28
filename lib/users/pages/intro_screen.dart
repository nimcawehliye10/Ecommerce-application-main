import 'package:flutter/material.dart';
import 'package:introduction_screen/introduction_screen.dart';
import 'package:ecommerce_app/users/widgets/navigation_bar.dart';
import 'package:ecommerce_app/constant/intro_preferences.dart';
import 'package:ecommerce_app/service/StorageService.dart';
import 'package:ecommerce_app/Admin/pages/admin_navigation.dart';

class IntroScreen extends StatefulWidget {
  const IntroScreen({Key? key}) : super(key: key);

  @override
  State<IntroScreen> createState() => _IntroScreenState();
}

class _IntroScreenState extends State<IntroScreen> {
  final introKey = GlobalKey<IntroductionScreenState>();

  void _onIntroEnd(context) async {
    // Mark intro as shown
    await IntroPreferences.setIntroShown();
    // Get user data
    final userData = await StorageService.getUserData();
    final isLogin = userData['isLogin'] ?? false;
    final role = userData['role'];
    Widget nextScreen;
    if (isLogin && role == 'admin') {
      nextScreen = AdminNavigation();
    } else {
      nextScreen = NavigationBarScreen();
    }
    // Navigate to the appropriate screen
    if (mounted) {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (_) => nextScreen),
      );
    }
  }

  Widget _buildImage(String assetName, [double width = 350]) {
    return Image.asset('images/$assetName', width: width);
  }

  @override
  Widget build(BuildContext context) {
    const bodyStyle = TextStyle(fontSize: 19.0);
    
    const pageDecoration = PageDecoration(
      titleTextStyle: TextStyle(fontSize: 28.0, fontWeight: FontWeight.w700),
      bodyTextStyle: bodyStyle,
      bodyPadding: EdgeInsets.fromLTRB(16.0, 0.0, 16.0, 16.0),
      pageColor: Colors.white,
      imagePadding: EdgeInsets.zero,
    );

    return IntroductionScreen(
      key: introKey,
      globalBackgroundColor: Colors.white,
      allowImplicitScrolling: true,
      autoScrollDuration: 3000,
      infiniteAutoScroll: false,
      
      pages: [
        PageViewModel(
          title: "Welcome to iibStore",
          body: "Your one-stop destination for all your shopping needs.",
          image: _buildImage('LOGO.png'),
          decoration: pageDecoration,
        ),
        PageViewModel(
          title: "Discover Amazing Products",
          body: "Browse through our extensive collection of high-quality products.",
          image: _buildImage('disc.png'),
          decoration: pageDecoration,
        ),
        PageViewModel(
          title: "Secure Checkout",
          body: "Enjoy a seamless and secure shopping experience with easy payment options.",
          image: Column(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Icon(
                Icons.security,
                size: 150.0,
                color: Color(0xff241f59),
              ),
              SizedBox(height: 10),
            ],
          ),
          decoration: pageDecoration.copyWith(
            imagePadding: EdgeInsets.zero,
            bodyAlignment: Alignment.center,
            titlePadding: EdgeInsets.only(top: 0, bottom: 8),
            descriptionPadding: EdgeInsets.fromLTRB(16.0, 0.0, 16.0, 16.0),
          ),
        ),
      ],
      onDone: () => _onIntroEnd(context),
      onSkip: () => _onIntroEnd(context),
      showSkipButton: true,
      skipOrBackFlex: 0,
      nextFlex: 0,
      showBackButton: false,
      back: const Icon(Icons.arrow_back),
      skip: const Text('Skip', style: TextStyle(fontWeight: FontWeight.w600)),
      next: const Icon(Icons.arrow_forward),
      done: const Text('Done', style: TextStyle(fontWeight: FontWeight.w600)),
      curve: Curves.fastLinearToSlowEaseIn,
      controlsMargin: const EdgeInsets.all(16),
      controlsPadding: const EdgeInsets.fromLTRB(8.0, 4.0, 8.0, 4.0),
      dotsDecorator: const DotsDecorator(
        size: Size(10.0, 10.0),
        color: Color(0xFFBDBDBD),
        activeSize: Size(22.0, 10.0),
        activeShape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(25.0)),
        ),
      ),
      dotsContainerDecorator: const ShapeDecoration(
        color: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(8.0)),
        ),
      ),
    );
  }
} 