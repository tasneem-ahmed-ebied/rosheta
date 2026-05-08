import 'package:flutter/material.dart';
import 'package:rosheta/view/choose_page/screen/choose_page.dart';
import 'package:rosheta/view/on_bourding/screen/on_bourding.dart';
import 'package:rosheta/view/sign_up/screen/sign_up.dart';

import '../view/cart_page/screen/cart_page.dart';
import '../view/details_page/screen/details_page.dart';
import '../view/home/screen/home_page.dart';
import '../view/location_page/screen/location_page.dart';
import '../view/login/screen/login.dart';
import '../view/login_intro/screen/login_intro.dart';
import '../view/splach_page/screens/splach_page.dart';
import '../view/widget/un_known_page.dart';

class RoutesManager {
  static Route<dynamic>? onGenerateRoute(RouteSettings settings) {
    Widget screen;
    String? name = settings.name;
    if (name == RouteName.splach.routeName) {
      screen = const SplashPage();
    } else if (name == RouteName.onbourding.routeName) {
      screen = const OnboardingPage();
    } else if (name == RouteName.loginIntro.routeName) {
      screen = const LoginIntroPage();
    } else if (name == RouteName.login.routeName) {
      screen = const Login();
    } else if (name == RouteName.signUp.routeName) {
      screen = const SignUp();
    } else if (name == RouteName.choose.routeName) {
      screen = const ChoosePage();
    } else if (name == RouteName.homePage.routeName) {
      screen = const HomePage();
    } else if (name == RouteName.detailsPage.routeName) {
      screen = const DetailsPage();
    } else if (name == RouteName.cartPage.routeName) {
      screen = const CartPage();
    } else if (name == RouteName.locationPage.routeName) {
      screen = const LocationPage();
    } else {
      screen = UnknownRouteScreen(route: settings.name ?? "");
    }
    return MaterialPageRoute(builder: (context) => screen, settings: settings);
  }
}

enum RouteName {
  splach("/"),
  onbourding("/onbourding"),
  loginIntro("/loginIntro"),
  choose("/choose"),
  login("/login"),
  signUp("/signUp"),
  homePage("/homePage"),
  detailsPage("/detailsPage"),
  cartPage("/cartPage"),
  locationPage("/locationPage");

  final String routeName;

  const RouteName(this.routeName);
}

///////////////////
