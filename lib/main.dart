import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'theme/app_theme.dart';

import 'providers/auth_provider.dart';
import 'providers/food_provider.dart';
import 'providers/cart_provider.dart';
import 'providers/theme_provider.dart';

import 'views/splash/splash_screen.dart';
import 'views/auth/login_screen.dart';
import 'views/auth/register_screen.dart';
import 'views/home/home_screen.dart';
import 'views/details/food_details_screen.dart';
import 'views/cart/cart_screen.dart';
import 'views/order/order_confirmation_screen.dart';
import 'views/more/profile_screen.dart';
import 'views/more/orders_screen.dart';
import 'views/more/settings_screen.dart';
import 'views/more/about_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const Bootstrap());
}

class Bootstrap extends StatelessWidget {
  const Bootstrap({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => FoodProvider()),
        ChangeNotifierProvider(create: (_) => CartProvider()),
        ChangeNotifierProvider(create: (_) => ThemeProvider()..load()),

      ],
        child: Consumer<ThemeProvider>(
          builder: (_, theme, __) => MaterialApp(
        debugShowCheckedModeBanner: false,
            title: 'SnackGo',
            theme: AppTheme.lightTheme,
            darkTheme: AppTheme.darkTheme,
            themeMode: theme.mode,
        initialRoute: '/',
        routes: {
          '/': (context) => const SplashScreen(),
          '/login': (context) => const LoginScreen(),
          '/register': (context) => const RegisterScreen(),
          '/home': (context) => const HomeScreen(),
          '/cart': (context) => const CartScreen(),
          '/order-confirmation': (context) => const OrderConfirmationScreen(),
          '/profile': (_) => const ProfileScreen(),
          '/orders': (_) => const OrdersScreen(),
          '/settings': (_) => const SettingsScreen(),
          '/about': (_) => const AboutScreen(),
        },
        // Food Details expects a FoodItem argument
        onGenerateRoute: (settings) {
          if (settings.name == '/details') {
            return MaterialPageRoute(
              builder: (_) => FoodDetailsScreen(food: settings.arguments),
            );
          }
          return null;
        },
      ),
        ),
    );
  }
}