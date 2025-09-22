import 'package:auto_route/auto_route.dart';

import 'app_router.gr.dart';

@AutoRouterConfig()
class AppRouter extends RootStackRouter {
  @override
  List<AutoRoute> get routes => [
        AutoRoute(page: LoginRoute.page, initial: true),
        AutoRoute(page: SignupRoute.page),
        AutoRoute(page: WelcomeRoute.page),
        AutoRoute(page: HomeRoute.page),
        AutoRoute(page: MusicListRoute.page),
        AutoRoute(page: AudioPlayerRoute.page),
      ];
}
