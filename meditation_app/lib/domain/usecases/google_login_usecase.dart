import 'package:meditation_app/domain/repositories/auth_repository.dart';
import '../entities/user_entity.dart';

class GoogleLoginUseCase {
  final AuthRepository repository;

  GoogleLoginUseCase(this.repository);

  Future<UserEntity?> call() {
    return repository.googleLogin();
  }
}
