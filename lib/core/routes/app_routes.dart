import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:project/core/di/injection.dart';
import 'package:project/features/auth/cubit/auth_cubit.dart';
import 'package:project/features/auth/presentation/pages/complete_page.dart';
import 'package:project/features/auth/presentation/pages/forgot_password_page.dart';
import 'package:project/features/auth/presentation/pages/login_page.dart';
import 'package:project/features/auth/presentation/pages/new_passsword_page.dart';
import 'package:project/features/auth/presentation/pages/new_password_complete_page.dart';
import 'package:project/features/auth/presentation/pages/reset_password_page.dart';
import 'package:project/features/auth/presentation/pages/reset_verification_page.dart';
import 'package:project/features/auth/presentation/pages/signup_page.dart';
import 'package:project/features/auth/presentation/pages/verification_page.dart';
import 'package:project/features/home/presentation/cubit/home_cubit.dart';
import 'package:project/features/home/presentation/pages/author_list_page.dart';
import 'package:project/features/home/presentation/pages/topofweek_all_page.dart';
import 'package:project/features/home/presentation/pages/vendors_page.dart';
import 'package:project/features/onboarding/presentation/pages/splash_page.dart';
import 'package:project/features/onboarding/presentation/pages/start_page.dart';
import 'package:project/main_page.dart';

class AppRoutes {
  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    final args = settings.arguments;
    switch (settings.name) {
      case '/splash':
        return MaterialPageRoute(builder: (context) => const SplashPage());
      case '/start':
        return MaterialPageRoute(builder: (context) => const StartPage());
      case '/logIn':
        return MaterialPageRoute(
          builder: (context) => BlocProvider(
            create: (context) => AuthCubit(),
            child: const LoginPage(),
          ),
        );
      case '/signUp':
        return MaterialPageRoute(
          builder: (context) => BlocProvider(
            create: (context) => AuthCubit(),
            child: const SignupPage(),
          ),
        );
      case '/verification':
        final email = args as String;
        return MaterialPageRoute(
          builder: (context) => BlocProvider(
            create: (context) => AuthCubit(),
            child: VerificationPage(verifiedEmail: email),
          ),
        );
      case '/completeSignUp':
        return MaterialPageRoute(builder: (context) => const CompletePage());
      case '/newPassword':
        final message = args as String;
        return MaterialPageRoute(
          builder: (context) => BlocProvider(
            create: (context) => AuthCubit(),
            child: NewPassswordPage(resetToken: message),
          ),
        );
      case '/resetPassword':
        return MaterialPageRoute(
          builder: (context) => BlocProvider(
            create: (context) => AuthCubit(),
            child: ResetPasswordPage(),
          ),
        );
      case '/forgotPassword':
        return MaterialPageRoute(
          builder: (context) => BlocProvider(
            create: (context) => AuthCubit(),
            child: ForgotPasswordPage(),
          ),
        );
      case '/newPasswordComplete':
        return MaterialPageRoute(
          builder: (context) => const NewPasswordCompletePage(),
        );
      case '/resetVerification':
        final email = args as String;

        return MaterialPageRoute(
          builder: (context) => BlocProvider(
            create: (context) => AuthCubit(),
            child: ResetVerificationPage(verifiedEmail: email),
          ),
        );
      case '/home':
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (context) => sl<HomeCubit>(),
            child: const MainPage(),
          ),
        );
      case '/topOfWeek':
        return MaterialPageRoute(
          builder: (context) => BlocProvider(
            create: (context) => sl<HomeCubit>(),
            child: TopOfWeekAllPage(),
          ),
        );
      case '/vendors':
        return MaterialPageRoute(
          builder: (context) => BlocProvider(
            create: (context) => sl<HomeCubit>(),

            child: VendorsPage(),
          ),
        );
      case '/authorsList':
        return MaterialPageRoute(
          builder: (context) => BlocProvider(
            create: (context) => sl<HomeCubit>(),
            child: AuthorListPage(),
          ),
        );

      default:
        return _errorRoute();
    }
  }

  static Route<dynamic> _errorRoute() {
    return MaterialPageRoute(
      builder: (context) => Scaffold(
        body: Center(
          child: Text('404 Page not found', style: TextStyle(fontSize: 24)),
        ),
      ),
    );
  }
}
