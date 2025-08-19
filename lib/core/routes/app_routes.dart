import 'package:iti_flutter_projec/core/constants/imports.dart';
import 'package:iti_flutter_projec/features/home/main_home.dart';
import 'package:iti_flutter_projec/features/places/pages/places_list_screan.dart';

class AppRoutes {
  static const login = '/login';
  static const signup = '/signup';
  static const home = '/home';
  static const profile = '/profile';
  static const notification = '/notification';
  static const homepage = '/homepage';
  // ignore: constant_identifier_names
  static const places_list = '/places_list';

  static const places_ditails = '/places_ditails';
  static Map<String, WidgetBuilder> get routes => {
    login: (_) => const Login(),
    signup: (_) => const RegisterPage(),
    homepage: (_) => const HomePage(),
    home: (_) => const MainPage(),
    profile: (_) => const ProfilePage(),
    notification: (_) => const NotificationsPage(),
    places_list: (_) => const PlacesListScreen(),
    places_ditails: (context) {
      final place = ModalRoute.of(context)!.settings.arguments as Place;
      return PlaceDetailsScreen(place: place);
    },
  };
}

// This class defines the routes for the application, mapping route names to their respective pages.
