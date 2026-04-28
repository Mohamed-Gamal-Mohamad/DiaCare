import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'core/theme/app_theme.dart';
import 'core/theme/cubit/theme_cubit.dart';
import 'core/storage/shared_prefs_helper.dart';
import 'core/storage/secure_storage_helper.dart';
import 'core/network/dio_client.dart';
import 'features/splash/presentation/screens/splash_screen.dart';
import 'features/auth/logic/cubit/auth_cubit.dart';
import 'features/auth/data/repositories/auth_repository.dart';
import 'features/auth/presentation/screens/login_screen.dart';
import 'features/profile/logic/cubit/profile_cubit.dart';
import 'features/profile/data/repositories/profile_repository.dart';
import 'features/prediction/logic/cubit/prediction_cubit.dart';
import 'features/prediction/data/repositories/prediction_repository.dart';
import 'features/articles/logic/cubit/article_cubit.dart';
import 'features/articles/data/repositories/article_repository.dart';

/// Global navigator key so the 401 interceptor can redirect without a BuildContext.
final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();

  final prefs = await SharedPreferences.getInstance();
  final sharedPrefsHelper = SharedPrefsHelper(prefs);

  runApp(
    EasyLocalization(
      supportedLocales: const [Locale('en'), Locale('ar')],
      path: 'assets/translations',
      fallbackLocale: const Locale('en'),
      child: MyApp(sharedPrefsHelper: sharedPrefsHelper),
    ),
  );
}

class MyApp extends StatefulWidget {
  final SharedPrefsHelper sharedPrefsHelper;

  const MyApp({super.key, required this.sharedPrefsHelper});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  late final SecureStorageHelper _secureStorage;
  late final DioClient _dioClient;
  late final AuthCubit _authCubit;

  @override
  void initState() {
    super.initState();
    _secureStorage = SecureStorageHelper();

    // Wire up 401 → logout → redirect to LoginScreen
    _dioClient = DioClient(
      _secureStorage,
      onUnauthorized: _handleUnauthorized,
    );

    _authCubit = AuthCubit(
      authRepository: AuthRepository(_dioClient.dio),
      secureStorage: _secureStorage,
    );
  }

  Future<void> _handleUnauthorized() async {
    await _secureStorage.deleteToken();
    _authCubit.emitInitial();

    navigatorKey.currentState?.pushAndRemoveUntil(
      MaterialPageRoute(builder: (_) => const LoginScreen()),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        // Expose SecureStorageHelper so SplashScreen can read the token
        // from the same instance used by DioClient
        RepositoryProvider<SecureStorageHelper>.value(value: _secureStorage),
        BlocProvider(create: (_) => ThemeCubit(widget.sharedPrefsHelper)),
        BlocProvider.value(value: _authCubit),
        BlocProvider(
          create: (_) => ProfileCubit(
            profileRepository: ProfileRepository(_dioClient.dio),
          ),
        ),
        BlocProvider(
          create: (_) => PredictionCubit(
            predictionRepository: PredictionRepository(_dioClient.dio),
          ),
        ),
        BlocProvider(
          create: (_) => ArticleCubit(
            articleRepository: ArticleRepository(_dioClient.dio),
          ),
        ),
      ],
      child: BlocBuilder<ThemeCubit, ThemeState>(
        builder: (context, state) {
          return MaterialApp(
            debugShowCheckedModeBanner: false,
            title: 'DiaCare',
            navigatorKey: navigatorKey,
            theme: AppTheme.lightTheme,
            darkTheme: AppTheme.darkTheme,
            themeMode: state.themeMode,
            localizationsDelegates: context.localizationDelegates,
            supportedLocales: context.supportedLocales,
            locale: context.locale,
            home: const SplashScreen(),
          );
        },
      ),
    );
  }
}
