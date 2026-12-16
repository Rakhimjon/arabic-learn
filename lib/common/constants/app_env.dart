abstract final class AppEnv {
  static const devMode = bool.fromEnvironment('DEV_MODE');
  static const onlyPortrait = bool.fromEnvironment('ONLY_PORTRAIT');
}
