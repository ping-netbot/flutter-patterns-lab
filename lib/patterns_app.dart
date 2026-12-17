import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:material_ui/material_ui.dart';

import 'presentation/catalog_cubit.dart';
import 'presentation/catalog_screen.dart';

class PatternsApp extends StatelessWidget {
  const PatternsApp({super.key, required this.di, this.fontFamily});
  final GetIt di;
  final String? fontFamily;
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    title: 'Architecture Lab',
    theme: ThemeData(
      colorSchemeSeed: const Color(0xff216052),
      useMaterial3: true,
      fontFamily: fontFamily,
    ),
    home: BlocProvider(
      create: (_) => di<CatalogCubit>()..fetch(),
      child: const CatalogScreen(),
    ),
  );
}
