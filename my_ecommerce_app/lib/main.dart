import 'package:flutter/material.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:my_ecommerce_app/screens/auth_wrapper.dart';
import 'package:my_ecommerce_app/providers/cart_provider.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:provider/provider.dart';
import 'firebase_options.dart';

const Color kRichBlack = Color(0xFF1D1F24);
const Color kBrown = Color(0xFF8B5E3C);
const Color kLightBrown = Color(0xFFD2B48C);
const Color kPureWhite = Color(0xFFFFFFFF);
const Color kDarkGray = Color(0xFF525252);
const Color kPurple = Color(0xFF9370DB);

void main() async {
  WidgetsBinding widgetsBinding = WidgetsFlutterBinding.ensureInitialized();
  FlutterNativeSplash.preserve(widgetsBinding: widgetsBinding);

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  final cartProvider = CartProvider();
  cartProvider.initializeAuthListener();

  runApp(
    ChangeNotifierProvider.value(
      value: cartProvider,
      child: const MyApp(),
    ),
  );

  FlutterNativeSplash.remove();
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'by.ARAE',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: kBrown,
          brightness: Brightness.dark,
          primary: kBrown,
          onPrimary: kPureWhite,
          secondary: kDarkGray,
          surface: kRichBlack,
        ),
        useMaterial3: true,

        scaffoldBackgroundColor: kRichBlack,

        textTheme: GoogleFonts.archivoBlackTextTheme(
          Theme.of(context).textTheme.copyWith(
            headlineLarge: Theme.of(context).textTheme.headlineLarge?.copyWith(
              fontSize: 32,
              fontWeight: FontWeight.w900,
              color: kPureWhite,
            ),
            titleLarge: Theme.of(context).textTheme.titleLarge?.copyWith(
              fontSize: 22,
              fontWeight: FontWeight.w900,
              color: kPureWhite,
            ),
            titleMedium: Theme.of(context).textTheme.titleMedium?.copyWith(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: kPureWhite,
            ),
            titleSmall: Theme.of(context).textTheme.titleSmall?.copyWith(
              fontSize: 16,
              fontWeight: FontWeight.w900,
              color: kPurple,
            ),
            bodyLarge: Theme.of(context).textTheme.bodyLarge?.copyWith(
              fontSize: 16,
              fontWeight: FontWeight.normal,
              color: kPureWhite,
            ),
            bodyMedium: Theme.of(context).textTheme.bodyMedium?.copyWith(
              fontSize: 14,
              fontWeight: FontWeight.normal,
              color: kPureWhite,
            ),
            labelSmall: Theme.of(context).textTheme.labelSmall?.copyWith(
              fontSize: 11,
              fontWeight: FontWeight.w500,
              color: kPurple,
            ),
            displaySmall: Theme.of(context).textTheme.displaySmall?.copyWith(
              fontSize: 36,
              fontWeight: FontWeight.normal,
              color: kPurple,
            ),
          ),
        ).apply(
          bodyColor: kPureWhite,
          displayColor: kPureWhite,
        ),

        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: kBrown,
            foregroundColor: kPureWhite,
            padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),

        inputDecorationTheme: InputDecorationTheme(
          hintStyle: TextStyle(color: kDarkGray),
          labelStyle: const TextStyle(color: kPureWhite),
          filled: true,
          fillColor: kRichBlack,

          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: kDarkGray, width: 1.0),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: kBrown, width: 2.0),
          ),
        ),

        textSelectionTheme: TextSelectionThemeData(
          cursorColor: kBrown,
          selectionColor: kBrown.withOpacity(0.5),
        ),

        cardTheme: const CardThemeData(
          elevation: 4,
          color: Color(0xFF282A30),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(12)),
          ),
          clipBehavior: Clip.antiAlias,
        ),

        appBarTheme: const AppBarTheme(
          backgroundColor: kRichBlack,
          foregroundColor: kPureWhite,
          elevation: 0,
          centerTitle: true,
        ),
      ),
      home: const AuthWrapper(),
    );
  }
}