import 'package:visa_world_map/app/app.dart';
import 'package:visa_world_map/app/haptics_gate.dart';
import 'package:visa_world_map/bootstrap.dart';

Future<void> main() {
  AppBinding();
  return bootstrap(() => const App());
}
