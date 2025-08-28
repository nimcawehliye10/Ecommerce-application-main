import 'package:ecommerce_app/Admin/controllers/admin_order_provider.dart';
import 'package:ecommerce_app/Admin/controllers/dashboard_provider.dart';
import 'package:ecommerce_app/Admin/controllers/order_provider.dart';
import 'package:ecommerce_app/Admin/controllers/product_provider.dart';
import 'package:ecommerce_app/Admin/controllers/product_providerT.dart';
import 'package:ecommerce_app/Admin/controllers/customers_provider.dart';
import 'package:ecommerce_app/Admin/pages/admin_navigation.dart';
import 'package:ecommerce_app/constant/intro_preferences.dart';
import 'package:ecommerce_app/constant/theme_provider.dart';
import 'package:ecommerce_app/service/StorageService.dart';
import 'package:ecommerce_app/users/controllers/cart_provider.dart';
import 'package:ecommerce_app/users/controllers/login_provider.dart';
import 'package:ecommerce_app/users/controllers/payment_provider.dart';
import 'package:ecommerce_app/users/controllers/product_provider.dart';
import 'package:ecommerce_app/users/controllers/register_provider.dart';
import 'package:ecommerce_app/users/controllers/address_provider.dart';
import 'package:ecommerce_app/users/controllers/order_provider.dart';
import 'package:ecommerce_app/users/controllers/order_provider.dart';
import 'package:ecommerce_app/users/pages/details_page.dart';
import 'package:ecommerce_app/users/pages/intro_screen.dart';
import 'package:ecommerce_app/users/pages/login.dart';
import 'package:ecommerce_app/users/widgets/navigation_bar.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(MultiProvider(providers: [
    ChangeNotifierProvider<LoginProvider>(create: (_) => LoginProvider()),
    ChangeNotifierProvider<RegisterProvider>(create: (_) => RegisterProvider()),
    ChangeNotifierProvider<DashboardProvider>(create: (_) => DashboardProvider()),
    ChangeNotifierProvider<ProductProvider>(create: (_) => ProductProvider()),
    ChangeNotifierProvider<ThemeProvider>(create: (_) => ThemeProvider()),
    ChangeNotifierProvider<ProductProviders>(create: (_) => ProductProviders()),
    ChangeNotifierProvider<ProductProvidert>(create: (_) => ProductProvidert()),
    ChangeNotifierProvider<CartProvider>(create: (_) => CartProvider()),
     ChangeNotifierProvider<UsersProvider>(create: (_) => UsersProvider()),
    ChangeNotifierProvider<OrderProviders>(create: (_) => OrderProviders()),
    ChangeNotifierProvider<OrderProvider>(create: (_) => OrderProvider()),
    ChangeNotifierProvider<AddressProvider>(create: (_) => AddressProvider()),
    ChangeNotifierProvider<CartProvider  >(create: (_) => CartProvider()),
  ], child: MyApp()));
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  Widget? _homeWidget;
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _initHome();
  }

  Future<void> _initHome() async {
    final introShown = await IntroPreferences.isIntroShown();
    if (!introShown) {
      setState(() {
        _homeWidget = const IntroScreen();
        _loading = false;
      });
    } else {
      final userData = await StorageService.getUserData();
      final isLogin = userData['isLogin'] ?? false;
      final role = userData['role'];
      if (isLogin && role == 'admin') {
        setState(() {
          _homeWidget = const AdminNavigation();
          _loading = false;
        });
      } else {
        setState(() {
          _homeWidget = const NavigationBarScreen();
          _loading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final themeprovider = Provider.of<ThemeProvider>(context);
    return MaterialApp(
      title: 'iibStore',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.light(),
      themeMode: themeprovider.currentMode,
      darkTheme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: Color((0xff241f59)),
        primaryColor: Colors.white,
        appBarTheme: AppBarTheme(
          backgroundColor: Color((0xff241f59)),
        ),
        colorScheme: ColorScheme.dark(
          primary: Colors.blueGrey,
          secondary: Colors.lightBlueAccent,
        ),
      ),
      home: _loading ? const Scaffold(body: Center(child: CircularProgressIndicator())) : _homeWidget,
    );
  }
}
