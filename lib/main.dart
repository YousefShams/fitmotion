import 'package:flutter/material.dart';
import 'package:fitmotion/shared/init/init.dart';
import 'package:fitmotion/shared/routes/app_routes.dart';
import 'package:fitmotion/shared/styles/app_styles.dart';


void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initApp();
  final initialRoute = await AppRoutes.initialRoute();
  runApp(MyApp(initialRoute));
}


final navigatorKey = GlobalKey<NavigatorState>();


class MyApp extends StatelessWidget {
  final Route<dynamic> initialRoute;
  const MyApp(this.initialRoute, {Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      navigatorKey: navigatorKey,
      theme: AppStyles.lightTheme(context),
      darkTheme: AppStyles.darkTheme(context),
      themeMode: ThemeMode.light,
      onGenerateRoute: AppRoutes.onGenerateRoute,
      onGenerateInitialRoutes: (_) => [initialRoute],
    );
  }

}

