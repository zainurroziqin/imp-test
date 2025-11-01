import 'package:get_it/get_it.dart';
import 'package:imp_test/application/pages/edit_screen/cubit/edit_cubit.dart';
import 'package:imp_test/application/pages/home_screen/cubit/logout_cubit.dart';
import 'package:imp_test/application/pages/home_screen/cubit/post_cubit.dart';
import 'package:imp_test/application/pages/login_screen/cubit/login_cubit.dart';
import 'package:imp_test/application/pages/splash_screen/cubit/check_login_cubit.dart';
import 'package:imp_test/core/request.dart';
import 'package:imp_test/data/datasources/local/auth_local_datasources.dart';
import 'package:imp_test/data/datasources/remote/auth_datasources.dart';
import 'package:imp_test/data/datasources/remote/post_datasources.dart';
import 'package:imp_test/data/repositories/auth_repo_impl.dart';
import 'package:imp_test/data/repositories/post_repo_impl.dart';
import 'package:imp_test/domain/repositories/auth_repo.dart';
import 'package:imp_test/domain/repositories/post_repo.dart';
import 'package:imp_test/domain/usecases/auth_usecases.dart';
import 'package:imp_test/domain/usecases/post_usecases.dart';
import 'package:shared_preferences/shared_preferences.dart';

final sl = GetIt.I;

Future<void> init() async {
  //application layer
  sl.registerFactory(() => LoginCubit(sl()));
  sl.registerFactory(() => PostCubit(sl(), sl()));
  sl.registerFactory(() => CheckLoginCubit(sl()));
  sl.registerFactory(() => EditCubit(sl(), sl()));
  sl.registerFactory(() => LogoutCubit(sl()));

  //domain layer
  sl.registerFactory(() => AuthUsecases(authRepo: sl()));
  sl.registerFactory(() => PostUsecases(postRepo: sl()));

  //data layer
  sl.registerFactory<AuthRepo>(
    () => AuthRepoImpl(authDatasources: sl(), authLocalDatasources: sl()),
  );
  sl.registerFactory<AuthDatasources>(() => AuthDatasourcesImpl(request: sl()));
  sl.registerFactory<AuthLocalDatasources>(
    () => AuthLocalDatasourcesImpl(sp: sl()),
  );
  sl.registerFactory<PostRepo>(() => PostRepoImpl(postDatasources: sl()));
  sl.registerFactory<PostDatasources>(() => PostDatasourcesImpl(request: sl()));

  //external
  sl.registerSingleton<Request>(Request());

  final sharedPreferences = await SharedPreferences.getInstance();
  sl.registerFactory(() => sharedPreferences);
}
