class DependenciesTypes {
  static final DependenciesTypes _instance = DependenciesTypes._internal();

  factory DependenciesTypes() {
    return _instance;
  }

  DependenciesTypes._internal();

  List<Map<String, int>> dependencyTypes = [];

}