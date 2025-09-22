import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:meditation_app/data/datasource/auth_services.dart';
import 'package:meditation_app/data/repository/auth_repository_impl.dart';
import 'package:meditation_app/domain/usecases/login_usecase.dart';
import 'package:meditation_app/domain/usecases/sign_up_usecase.dart';
import 'package:meditation_app/domain/usecases/google_login_usecase.dart';

final authServiceProvider = Provider((ref) => AuthService());
final authRepositoryProvider = Provider(
  (ref) => AuthRepositoryImpl(ref.read(authServiceProvider)),
);

final loginUseCaseProvider = Provider(
  (ref) => LoginUseCase(ref.read(authRepositoryProvider)),
);

final signupUseCaseProvider = Provider(
  (ref) => SigupUseCase(ref.read(authRepositoryProvider)),
);

final googleLoginUseCaseProvider = Provider(
  (ref) => GoogleLoginUseCase(ref.read(authRepositoryProvider)),
);
