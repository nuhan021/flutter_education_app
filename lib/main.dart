import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:new_flutter_interview/core/common/apps/sort_video_provider.dart';
import 'package:new_flutter_interview/core/common/apps/user_provider.dart';
import 'package:new_flutter_interview/features/auth/data/datasources/remote/remote_datasource.dart';
import 'package:new_flutter_interview/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:new_flutter_interview/features/reels/data/datasources/remote/video_datasource.dart';
import 'package:new_flutter_interview/features/reels/presentation/cubit/video_cubit.dart';
import 'package:provider/provider.dart';
import 'core/resources/colours.dart';
import 'core/services/router.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setEnabledSystemUIMode(
      SystemUiMode.edgeToEdge); // OR immersive, leanBack, etc.
  SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle(
    statusBarColor: Colours.primary,
    statusBarIconBrightness: Brightness.light,
  ));

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        BlocProvider(create: (context) => AuthCubit(RemoteDatasource()),),
        ChangeNotifierProvider(create: (context) => UserProvider(),),
        ChangeNotifierProvider(create: (context) => SortVideoProvider(),),
      ],
      child: MaterialApp(
        title: 'Flutter Demo',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colours.primary),
          textTheme: GoogleFonts.workSansTextTheme(
            Theme
                .of(context)
                .textTheme,
          ),
        ),
        onGenerateRoute: generateRoute,
      ),
    );
  }
}
