enum ThemeState {
  system,
  light,
  dark;

  bool get isDark => this == ThemeState.dark;
}

extension BoolExtension on bool {
  ThemeState toThemeState() {
    if (this) return ThemeState.dark;
    return ThemeState.light;
  }
}
