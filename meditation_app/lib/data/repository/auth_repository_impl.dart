import 'package:meditation_app/data/datasource/auth_services.dart';
import 'package:meditation_app/domain/entities/user_entity.dart';
import 'package:meditation_app/domain/repositories/auth_repository.dart';


class AuthRepositoryImpl implements AuthRepository {
  final AuthService service;

  AuthRepositoryImpl(this.service);

  @override
  Future<UserEntity> login(String email, String password) async {
    final userCredential = await service.signInWithEmail(
      email: email,
      password: password,
    );
    final user = userCredential!.user!;
    return UserEntity(
      id: user.uid,
      email: user.email ?? "",
      name: user.displayName,
    );
  }

  @override
  Future<UserEntity> signup(String email, String password) async {
    final userCredential = await service.signUpWithEmail(
      email: email,
      password: password,
    );
    final user = userCredential!.user!;
    return UserEntity(
      id: user.uid,
      email: user.email ?? "",
      name: user.displayName,
    );
  }

  @override
  Future<UserEntity?> googleLogin() async {
    final user = await service.signInWithGoogle();
    if (user == null) return null;
    return UserEntity(id: user.uid, email: user.email ?? "", name: user.displayName);
  }

 
}
