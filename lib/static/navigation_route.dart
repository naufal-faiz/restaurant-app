enum NavigationRoute {
  mainRoute("/"),
  detailRoute("/detail"),
  settingRoute("/setting");

  final String name;
  const NavigationRoute(this.name);
}
