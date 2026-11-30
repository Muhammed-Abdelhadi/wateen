import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:wateen/features/on_boarding/presentation/views/on_boarding_view.dart';
import 'package:wateen/features/splash/Presentation/views/widgets/animated_entry.dart';
import 'package:wateen/features/splash/Presentation/views/widgets/pulse_line_widget.dart';
import 'package:wateen/generated/assets.dart';

class SplashView extends StatefulWidget {
  const SplashView({super.key});

  @override
  State<SplashView> createState() => _SplashViewState();
}

class _SplashViewState extends State<SplashView> {
  void initState() {
    super.initState();
    _navigateToHome();
  }
  Future<void> _navigateToHome() async {
    await Future.delayed(const Duration(seconds: 4));

    if (!mounted) return;

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => const OnBoardingView(),
      ),
    );
  }
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: Center(
            child: AnimatedEntry(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SizedBox(height: 200),
                  Image.asset(
                    Assets.wateenLogo,
                    height: 200,
                    width: 200,
                  ),
                  const SizedBox(height: 32),
                  const PulseLineWidget(),
                ],
              ),
            ),
          ),
        ),

        // Bottom Curves
        SizedBox(
          width: double.infinity,
          child: SvgPicture.asset(
            Assets.splashBottomCurves,
            fit: BoxFit.fill,
          ),
        ),
      ],
    );
  }
}
