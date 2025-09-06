import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:dio/dio.dart';

import '../network/network_info.dart';
import '../services/firebase_auth_service.dart';

// Onboarding
import '../../features/onboarding/data/datasources/onboarding_local_data_source.dart';
import '../../features/onboarding/data/repositories/onboarding_repository_impl.dart';
import '../../features/onboarding/domain/repositories/onboarding_repository.dart';
import '../../features/onboarding/domain/usecases/get_onboarding_data.dart';
import '../../features/onboarding/domain/usecases/mark_onboarding_completed.dart';
import '../../features/onboarding/domain/usecases/authenticate_user.dart';
import '../../features/onboarding/domain/usecases/sign_up_user.dart';

// Questionnaire
import '../../features/questionnaire/data/datasources/questionnaire_local_data_source.dart';
import '../../features/questionnaire/data/repositories/questionnaire_repository_impl.dart';
import '../../features/questionnaire/domain/repositories/questionnaire_repository.dart';
import '../../features/questionnaire/domain/usecases/get_skills_questions.dart';
import '../../features/questionnaire/domain/usecases/save_skills_data.dart';
import '../../features/questionnaire/domain/usecases/complete_questionnaire.dart';

// Home
import '../../features/home/data/datasources/home_local_data_source.dart';
import '../../features/home/data/repositories/home_repository_impl.dart';
import '../../features/home/domain/repositories/home_repository.dart';
import '../../features/home/domain/usecases/get_user_profile.dart';

final sl = GetIt.instance;

Future<void> init() async {
  // External
  final sharedPreferences = await SharedPreferences.getInstance();
  sl.registerLazySingleton(() => sharedPreferences);
  
  // Network
  sl.registerLazySingleton(() => Dio());
  sl.registerLazySingleton<NetworkInfo>(() => NetworkInfoImpl());
  
  // Firebase
  sl.registerLazySingleton(() => FirebaseAuthService());
  
  // Onboarding
  sl.registerLazySingleton<OnboardingLocalDataSource>(
    () => OnboardingLocalDataSourceImpl(
      sharedPreferences: sl(),
      firebaseAuthService: sl(),
    ),
  );
  sl.registerLazySingleton<OnboardingRepository>(
    () => OnboardingRepositoryImpl(localDataSource: sl()),
  );
  sl.registerLazySingleton(() => GetOnboardingData(sl()));
  sl.registerLazySingleton(() => MarkOnboardingCompleted(sl()));
  sl.registerLazySingleton(() => AuthenticateUser(sl()));
  sl.registerLazySingleton(() => SignUpUser(sl()));
  
  // Questionnaire
  sl.registerLazySingleton<QuestionnaireLocalDataSource>(
    () => QuestionnaireLocalDataSourceImpl(sharedPreferences: sl()),
  );
  sl.registerLazySingleton<QuestionnaireRepository>(
    () => QuestionnaireRepositoryImpl(localDataSource: sl()),
  );
  sl.registerLazySingleton(() => GetSkillsQuestions(sl()));
  sl.registerLazySingleton(() => SaveSkillsData(sl()));
  sl.registerLazySingleton(() => CompleteQuestionnaire(sl()));
  
  // Home
  sl.registerLazySingleton<HomeLocalDataSource>(
    () => HomeLocalDataSourceImpl(sharedPreferences: sl()),
  );
  sl.registerLazySingleton<HomeRepository>(
    () => HomeRepositoryImpl(localDataSource: sl()),
  );
  sl.registerLazySingleton(() => GetUserProfile(sl()));
}
