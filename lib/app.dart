import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'blocs/analysis_bloc.dart';
import 'blocs/auth_bloc.dart';
import 'blocs/cdss_bloc.dart';
import 'core/app_router.dart';
import 'core/app_theme.dart';
import 'di.dart';

class AiCdssApp extends StatelessWidget {
  const AiCdssApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => sl<AuthBloc>()),
        BlocProvider(create: (_) => sl<CdssBloc>()),
        BlocProvider(create: (_) => sl<AnalysisBloc>()),
      ],
      child: MaterialApp.router(
        title: 'AI CDSS',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light,
        darkTheme: AppTheme.dark,
        themeMode: ThemeMode.light,
        routerConfig: appRouter,
      ),
    );
  }
}
