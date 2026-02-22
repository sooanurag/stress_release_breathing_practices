abstract class HomeLocalDataSource {
  List<String> getGoalKeys();
}

class HomeLocalDataSourceImpl implements HomeLocalDataSource {
  const HomeLocalDataSourceImpl();

  @override
  List<String> getGoalKeys() {
    return const <String>['stress_release', 'improve_focus'];
  }
}
