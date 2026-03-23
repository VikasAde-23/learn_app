import 'package:clean_framework/clean_framework.dart';
import 'package:clean_framework/clean_framework_defaults.dart';

locator() => LearnAppLocator();

Logger logger() => LearnAppLocator().logger;
Repository repository() => LearnAppLocator().repository;

class LearnAppLocator implements Locator {
  LearnAppLocator._();

  factory LearnAppLocator() {
    Locator.init(LearnAppLocator._());
    return Locator.getInstance();
  }

  @override
  Connectivity connectivity = AlwaysOnlineConnectivity();

  @override
  Logger logger = ConsoleLogger(LogLevel.debug);

  Repository repository = Repository();
  

  void dispose() => Locator.dispose();
}
