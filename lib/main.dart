import 'package:iti_flutter_projec/core/constants/imports.dart';
import 'package:iti_flutter_projec/features/places/bloc/place_bloc.dart';
import 'package:iti_flutter_projec/features/places/model/repository.dart';
import 'package:provider/provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        BlocProvider<PlaceBloc>(
          create: (context) => PlaceBloc(placeRepository: PlaceRepository()),
        ),
        BlocProvider<RegisterBloc>(create: (context) => RegisterBloc()),

        // يمكنك إضافة BlocProvider هنا إذا أردت
      ],
      child: MaterialApp(
        title: 'iti_flutter_projec',
        theme: ThemeData(
          primarySwatch: Colors.blue,
          visualDensity: VisualDensity.adaptivePlatformDensity,
        ),

        initialRoute: AppRoutes.home,
        routes: AppRoutes.routes,
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}
