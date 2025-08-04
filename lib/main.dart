import 'package:flutter/material.dart';
import 'package:dehqon_market/screens/home_screen.dart';
import 'package:dehqon_market/screens/cart_screen.dart';
import 'package:dehqon_market/screens/orders_screen.dart';
import 'package:dehqon_market/screens/settings_screen.dart';
import 'package:iconsax/iconsax.dart';
import 'package:provider/provider.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:dehqon_market/providers/cart_provider.dart';

final RouteObserver<ModalRoute<void>> routeObserver =
    RouteObserver<ModalRoute<void>>();

Future<void> main() async {
  // Flutter ishga tushishini kutish
  WidgetsFlutterBinding.ensureInitialized();

  // Supabase'ni ishga tushirish
  await Supabase.initialize(
    // O'zingizning Supabase Project URL'ingizni qo'ying
    url: 'https://dwtxfveueykeapnfcqvu.supabase.co',

    // O'zingizning Supabase anon public Key'ingizni qo'ying
    anonKey:
        'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImR3dHhmdmV1ZXlrZWFwbmZjcXZ1Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3NTI5MDQ2MzIsImV4cCI6MjA2ODQ4MDYzMn0.JzEfkBqDBzyvHGhUH_oaHRfLwc-blmPRPM9YlAVkbGI',
  );

  await initializeDateFormatting('uz_UZ', null);

  runApp(
    // Ilovani Provider bilan o'rab qo'yamiz
    ChangeNotifierProvider(
      create: (context) => CartProvider(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => CartProvider(),
      child: MaterialApp(
        title: 'Dehqon Market',
        theme: ThemeData(
          primarySwatch: Colors.blue,
          appBarTheme: const AppBarTheme(
            backgroundColor: Colors.white,
            foregroundColor: Colors.black,
            elevation: 2,
          ),
        ),
        debugShowCheckedModeBanner: false,
        home: const SplashScreen(),
        navigatorObservers: [routeObserver],
      ),
    );
  }
}

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 2), () {
      Navigator.of(
        context,
      ).pushReplacement(MaterialPageRoute(builder: (_) => const MainScreen()));
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              'assets/logo.png',
              width: 220,
              height: 220,
              fit: BoxFit.contain,
            ),
          ],
        ),
      ),
    );
  }
}

// Main Navigation Screen
class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0;

  // Navigation pages list
  static const List<Widget> _pages = <Widget>[
    HomeScreen(),
    CartScreen(),
    OrdersScreen(),
    SettingsScreen(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: _selectedIndex, children: _pages),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.white,
        elevation: 8,
        selectedItemColor: Colors.blue,
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,
        showSelectedLabels: true,
        showUnselectedLabels: true,
        iconSize: 24,
        unselectedLabelStyle: const TextStyle(fontSize: 12),
        selectedLabelStyle: const TextStyle(fontSize: 12),
        selectedIconTheme: const IconThemeData(size: 24),
        unselectedIconTheme: const IconThemeData(size: 24),
        selectedFontSize: 12,
        items: <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(Iconsax.home),
            activeIcon: Icon(Iconsax.home),
            label: 'Bosh sahifa',
          ),
          BottomNavigationBarItem(
            icon: Icon(Iconsax.shopping_cart),
            activeIcon: Icon(Iconsax.shopping_cart),
            label: 'Savat',
          ),
          BottomNavigationBarItem(
            icon: Icon(Iconsax.receipt_2),
            activeIcon: Icon(Iconsax.receipt_2),
            label: 'Buyurtmalar',
          ),
          BottomNavigationBarItem(
            icon: Icon(Iconsax.setting),
            activeIcon: Icon(Iconsax.setting),
            label: 'Sozlamalar',
          ),
        ],
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
      ),
    );
  }
}
