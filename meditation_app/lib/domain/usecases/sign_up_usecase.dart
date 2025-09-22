import 'package:meditation_app/domain/repositories/auth_repository.dart';

import '../entities/user_entity.dart';


class SigupUseCase {
  final AuthRepository repository;

  SigupUseCase(this.repository);

  Future<UserEntity> call(String email, String password) {
    return repository.signup(email, password);
  }
}
