import 'package:dr_plant/core/constants/app_theme.dart';
import 'package:dr_plant/features/auth/cubit/auth_cubit.dart';
import 'package:dr_plant/features/auth/presentation/pages/auth_page.dart';
import 'package:dr_plant/features/diagnosis/logic/cubit/diagnosis_cubit.dart';
import 'package:dr_plant/features/diagnosis/presentation/pages/diagnosis_page.dart';
import 'package:dr_plant/features/diseases/cubit/diseases_cubit.dart';
import 'package:dr_plant/features/diseases/data/services/disease_data_source.dart';
import 'package:dr_plant/features/diseases/presentation/all_diseases_page.dart';
import 'package:dr_plant/features/home/logic/home_cubit/home_cubit.dart';
import 'package:dr_plant/features/home/logic/home_header_cubit/home_headr_cubit.dart';
import 'package:dr_plant/features/home/presentation/page/home_page.dart';
import 'package:dr_plant/features/onboarding/presentation/page/onboarding_screen.dart';
import 'package:dr_plant/features/plants/presentation/pages/all_plants_page.dart';
import 'package:dr_plant/features/soil_monitoring/presentation/pages/soil_monitoring_page.dart';
import 'package:dr_plant/features/splash/splash_screen.dart';
import 'package:dr_plant/firebase_options.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive_flutter/hive_flutter.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  await Hive.openBox('drPlantCache');
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const DrPlantApp());
}

class DrPlantApp extends StatelessWidget {
  const DrPlantApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<AuthCubit>(create: (context) => AuthCubit()),
        BlocProvider<HomeCubit>(
          create: (context) => HomeCubit()..getHomeData(),
        ),
        BlocProvider<HomeHeaderCubit>(create: (context) => HomeHeaderCubit()),
        BlocProvider<DiseaseCubit>(
          create: (context) => DiseaseCubit(DiseaseDataSource())..getDiseases(),
        ),
        BlocProvider<DiagnosisCubit>(create: (context) => DiagnosisCubit()),      ],
      child: MaterialApp(
        routes: {
          '/auth': (context) => const AuthPage(),
          '/onboarding': (context) => const OnboardingScreen(),
          'soil_monitoring':(context) => PlantHealthScreen(),
          '/home': (context) => const HomePage(),
          '/all_plants': (context) => const AllPlantsPage(),
          '/scan': (context) => const DiagnosisPage(),
          '/all_diseases': (context) => const AllDiseasesPage(),
        },
        theme: AppTheme.light,
        debugShowCheckedModeBanner: false,
        title: 'Dr Plant',
        home: SplashScreen(),
      ),
    );
  }
}
