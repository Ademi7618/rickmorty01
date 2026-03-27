import 'package:injectable/injectable.dart';
import 'package:get_it/get_it.dart';
import 'package:rickmorty01/di/inject_module.config.dart';

final getIt = GetIt.instance;

@InjectableInit(
  initializerName: 'init',
  preferRelativeImports: true,
  asExtension: true,
)
void configureDependencies() => getIt.init();
