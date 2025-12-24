import 'package:ar_flutter_v1/app/router/app_routes.dart';
import 'package:ar_flutter_v1/app/theme/app_theme.dart';
import 'package:ar_flutter_v1/app/theme/theme_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AppAr extends StatelessWidget {
  const AppAr({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) => ThemeCubit(),
        ),
      ],
      child: BlocBuilder<ThemeCubit, ThemeMode>(
        builder: (context, theme) => MaterialApp.router(
          debugShowCheckedModeBanner: false,
          title: 'Scube Tech Task',
          theme: AppTheme.light,
          darkTheme: AppTheme.dark,
          themeMode: theme,
          routerConfig: goRouter,
        ),
      ),
    );
  }
}
