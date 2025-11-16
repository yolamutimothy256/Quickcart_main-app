import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:go_router/go_router.dart';
import 'package:quickcart/data/api_client.dart';
import 'package:quickcart/data/token_manager.dart';
import 'package:quickcart/ui/welcome/welcome_screen.dart';
import 'package:quickcart/ui/auth/login_screen.dart';
import 'package:quickcart/ui/auth/signup_screen.dart';
import 'package:quickcart/ui/home/home_screen.dart';
import 'package:quickcart/ui/search/search_screen.dart';
import 'package:quickcart/ui/product/product_detail_screen.dart';
import 'package:quickcart/ui/cart/cart_screen.dart';
import 'package:quickcart/ui/checkout/checkout_screen.dart';
import 'package:quickcart/ui/order/order_confirmation_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Initialize SharedPreferences
  final prefs = await SharedPreferences.getInstance();
  TokenManager.initialize(prefs);
  
  runApp(const QuickCartApp());
}

class QuickCartApp extends StatelessWidget {
  const QuickCartApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        Provider<ApiClient>(
          create: (_) => ApiClient(),
        ),
      ],
      child: MaterialApp.router(
        title: 'QuickCart',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          useMaterial3: true,
          colorScheme: ColorScheme.fromSeed(
            seedColor: const Color(0xFF6366F1), // Indigo
            primary: const Color(0xFF6366F1),
            secondary: const Color(0xFF8B5CF6),
            surface: Colors.white,
            background: const Color(0xFFF8F9FA),
          ),
          scaffoldBackgroundColor: const Color(0xFFF8F9FA),
          appBarTheme: const AppBarTheme(
            elevation: 0,
            centerTitle: true,
            backgroundColor: Colors.white,
            foregroundColor: Color(0xFF1F2937),
            titleTextStyle: TextStyle(
              color: Color(0xFF1F2937),
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          cardTheme: CardTheme(
            elevation: 2,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
          ),
          inputDecorationTheme: InputDecorationTheme(
            filled: true,
            fillColor: Colors.white,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: Color(0xFFE5E7EB)),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: Color(0xFFE5E7EB)),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: Color(0xFF6366F1), width: 2),
            ),
            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
          ),
          elevatedButtonTheme: ElevatedButtonThemeData(
            style: ElevatedButton.styleFrom(
              elevation: 0,
              padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 32),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              backgroundColor: const Color(0xFF6366F1),
              foregroundColor: Colors.white,
              textStyle: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
        routerConfig: _router,
      ),
    );
  }
}

final GoRouter _router = GoRouter(
  initialLocation: '/welcome',
  redirect: (context, state) {
    // If onboarding is completed, redirect to login if on welcome screen
    if (TokenManager.isOnboardingCompleted && state.matchedLocation == '/welcome') {
      return '/login';
    }
    // If user is logged in and on login/signup, redirect to home
    if (TokenManager.isLoggedIn && (state.matchedLocation == '/login' || state.matchedLocation == '/signup')) {
      return '/home';
    }
    return null; // No redirect needed
  },
  routes: [
    GoRoute(
      path: '/welcome',
      builder: (context, state) => const WelcomeScreen(),
    ),
    GoRoute(
      path: '/login',
      builder: (context, state) => const LoginScreen(),
    ),
    GoRoute(
      path: '/signup',
      builder: (context, state) => const SignUpScreen(),
    ),
    GoRoute(
      path: '/home',
      builder: (context, state) => const HomeScreen(),
    ),
    GoRoute(
      path: '/search',
      builder: (context, state) {
        final categoryId = state.uri.queryParameters['category_id'];
        return SearchScreen(
          categoryId: categoryId != null ? int.tryParse(categoryId) : null,
        );
      },
    ),
    GoRoute(
      path: '/product/:id',
      builder: (context, state) {
        final productId = int.tryParse(state.pathParameters['id'] ?? '');
        if (productId == null) {
          return const Scaffold(
            body: Center(child: Text('Invalid product ID')),
          );
        }
        return ProductDetailScreen(productId: productId);
      },
    ),
    GoRoute(
      path: '/cart',
      builder: (context, state) => const CartScreen(),
    ),
    GoRoute(
      path: '/checkout',
      builder: (context, state) => const CheckoutScreen(),
    ),
    GoRoute(
      path: '/order-confirmation',
      builder: (context, state) {
        final orderNumber = state.uri.queryParameters['order_number'] ?? '';
        final estimatedDelivery = state.uri.queryParameters['estimated_delivery'] ?? '';
        final total = state.uri.queryParameters['total'] ?? '';
        return OrderConfirmationScreen(
          orderNumber: orderNumber,
          estimatedDelivery: estimatedDelivery,
          total: total,
        );
      },
    ),
  ],
);

