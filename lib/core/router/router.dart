import 'package:flutter/material.dart';

final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

Route<dynamic>? onGenerateRoute(RouteSettings settings) => null;

class MagicRouter {
  static BuildContext currentContext = navigatorKey.currentContext!;

  static Future<dynamic> navigateTo(context, Widget page) =>
      Navigator.of(context).push(createRoute(page));

  static Future<dynamic> navigateAndPopAll(Widget page) =>
      navigatorKey.currentState!
          .pushAndRemoveUntil(_materialPageRoute(page), (_) => false);

  static Future<dynamic> navigateAndPopUntilFirstPage(Widget page) =>
      navigatorKey.currentState!.pushAndRemoveUntil(
          _materialPageRoute(page), (route) => route.isFirst);

  static Future<dynamic> navigateAndReplacement(Widget page) =>
      navigatorKey.currentState!.pushReplacement(_materialPageRoute(page));

  static void pop([Object? result]) => navigatorKey.currentState!.pop(result);

  static Route<dynamic> _materialPageRoute(Widget page) =>
      MaterialPageRoute(builder: (_) => page);
}

Route createRoute(Widget screen) {
  return PageRouteBuilder(
    transitionDuration: const Duration(milliseconds: 600), // الدخول
    reverseTransitionDuration: const Duration(milliseconds: 600), // الرجوع
    pageBuilder: (context, animation, secondaryAnimation) => screen,
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      const curve = Curves.easeInOutCubic;

      // الدخول (Forward animation)
      final slideIn = Tween<Offset>(
        begin: const Offset(0.0, 0.2),
        end: Offset.zero,
      ).chain(CurveTween(curve: curve));

      final scaleIn = Tween<double>(
        begin: 0.9,
        end: 1.0,
      ).chain(CurveTween(curve: curve));

      final fadeIn = Tween<double>(
        begin: 0.0,
        end: 1.0,
      ).chain(CurveTween(curve: curve));

      // الرجوع (Reverse animation)
      final slideOut = Tween<Offset>(
        begin: Offset.zero,
        end: const Offset(0.0, 0.2),
      ).chain(CurveTween(curve: curve));

      final scaleOut = Tween<double>(
        begin: 1.0,
        end: 0.9,
      ).chain(CurveTween(curve: curve));

      final fadeOut = Tween<double>(
        begin: 1.0,
        end: 0.0,
      ).chain(CurveTween(curve: curve));

      return SlideTransition(
        position: animation.drive(slideIn),
        child: SlideTransition(
          position: secondaryAnimation.drive(slideOut),
          child: ScaleTransition(
            scale: animation.drive(scaleIn),
            child: ScaleTransition(
              scale: secondaryAnimation.drive(scaleOut),
              child: FadeTransition(
                opacity: animation.drive(fadeIn),
                child: FadeTransition(
                    opacity: secondaryAnimation.drive(fadeOut), child: child),
              ),
            ),
          ),
        ),
      );
    },
  );
}
