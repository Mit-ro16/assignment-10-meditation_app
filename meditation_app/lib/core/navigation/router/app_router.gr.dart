// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouterGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:auto_route/auto_route.dart' as _i7;
import 'package:flutter/material.dart' as _i8;
import 'package:meditation_app/domain/entities/audio_entity.dart' as _i9;
import 'package:meditation_app/presentation/features/audio/screen/audio_player_screen.dart'
    as _i1;
import 'package:meditation_app/presentation/features/authentication/screen/login_screen.dart'
    as _i3;
import 'package:meditation_app/presentation/features/authentication/screen/signup_screen.dart'
    as _i5;
import 'package:meditation_app/presentation/features/home/screen/home_screen.dart'
    as _i2;
import 'package:meditation_app/presentation/features/music/music_list_screen.dart'
    as _i4;
import 'package:meditation_app/presentation/features/welcome/screen/welcome_screen.dart'
    as _i6;

/// generated route for
/// [_i1.AudioPlayerScreen]
class AudioPlayerRoute extends _i7.PageRouteInfo<AudioPlayerRouteArgs> {
  AudioPlayerRoute({
    _i8.Key? key,
    required _i9.AudioEntity audio,
    List<_i7.PageRouteInfo>? children,
  }) : super(
         AudioPlayerRoute.name,
         args: AudioPlayerRouteArgs(key: key, audio: audio),
         initialChildren: children,
       );

  static const String name = 'AudioPlayerRoute';

  static _i7.PageInfo page = _i7.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<AudioPlayerRouteArgs>();
      return _i1.AudioPlayerScreen(key: args.key, audio: args.audio);
    },
  );
}

class AudioPlayerRouteArgs {
  const AudioPlayerRouteArgs({this.key, required this.audio});

  final _i8.Key? key;

  final _i9.AudioEntity audio;

  @override
  String toString() {
    return 'AudioPlayerRouteArgs{key: $key, audio: $audio}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! AudioPlayerRouteArgs) return false;
    return key == other.key && audio == other.audio;
  }

  @override
  int get hashCode => key.hashCode ^ audio.hashCode;
}

/// generated route for
/// [_i2.HomeScreen]
class HomeRoute extends _i7.PageRouteInfo<void> {
  const HomeRoute({List<_i7.PageRouteInfo>? children})
    : super(HomeRoute.name, initialChildren: children);

  static const String name = 'HomeRoute';

  static _i7.PageInfo page = _i7.PageInfo(
    name,
    builder: (data) {
      return const _i2.HomeScreen();
    },
  );
}

/// generated route for
/// [_i3.LoginScreen]
class LoginRoute extends _i7.PageRouteInfo<void> {
  const LoginRoute({List<_i7.PageRouteInfo>? children})
    : super(LoginRoute.name, initialChildren: children);

  static const String name = 'LoginRoute';

  static _i7.PageInfo page = _i7.PageInfo(
    name,
    builder: (data) {
      return const _i3.LoginScreen();
    },
  );
}

/// generated route for
/// [_i4.MusicListScreen]
class MusicListRoute extends _i7.PageRouteInfo<void> {
  const MusicListRoute({List<_i7.PageRouteInfo>? children})
    : super(MusicListRoute.name, initialChildren: children);

  static const String name = 'MusicListRoute';

  static _i7.PageInfo page = _i7.PageInfo(
    name,
    builder: (data) {
      return const _i4.MusicListScreen();
    },
  );
}

/// generated route for
/// [_i5.SignupScreen]
class SignupRoute extends _i7.PageRouteInfo<void> {
  const SignupRoute({List<_i7.PageRouteInfo>? children})
    : super(SignupRoute.name, initialChildren: children);

  static const String name = 'SignupRoute';

  static _i7.PageInfo page = _i7.PageInfo(
    name,
    builder: (data) {
      return const _i5.SignupScreen();
    },
  );
}

/// generated route for
/// [_i6.WelcomeScreen]
class WelcomeRoute extends _i7.PageRouteInfo<WelcomeRouteArgs> {
  WelcomeRoute({
    _i8.Key? key,
    required String name,
    List<_i7.PageRouteInfo>? children,
  }) : super(
         WelcomeRoute.name,
         args: WelcomeRouteArgs(key: key, name: name),
         initialChildren: children,
       );

  static const String name = 'WelcomeRoute';

  static _i7.PageInfo page = _i7.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<WelcomeRouteArgs>();
      return _i6.WelcomeScreen(key: args.key, name: args.name);
    },
  );
}

class WelcomeRouteArgs {
  const WelcomeRouteArgs({this.key, required this.name});

  final _i8.Key? key;

  final String name;

  @override
  String toString() {
    return 'WelcomeRouteArgs{key: $key, name: $name}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! WelcomeRouteArgs) return false;
    return key == other.key && name == other.name;
  }

  @override
  int get hashCode => key.hashCode ^ name.hashCode;
}
