import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'core/theme/AppTheme.dart';
import 'screens/navigation/MainNavigation.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // إعداد شريط الحالة
  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,
    statusBarIconBrightness: Brightness.light,
  ));

  // تأمين الاتجاه العمودي فقط
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  runApp(const WatchNowApp());
}

class WatchNowApp extends StatelessWidget {
  const WatchNowApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'كلاكيت سينما',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkTheme,
      // دعم اللغة العربية وRTL
      locale: const Locale('ar', 'SA'),
      supportedLocales: const [
        Locale('ar', 'SA'),
        Locale('en', 'US'),
      ],
      localizationsDelegates: const [
        // flutter_localizations delegates
      ],
      builder: (context, child) {
        return Directionality(
          textDirection: TextDirection.rtl,
          child: child!,
        );
      },
      home: const MainNavigation(),
    );
  }
}
