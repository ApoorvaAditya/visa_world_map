import 'package:alchemist/alchemist.dart';
import 'package:fpdart/fpdart.dart';
import 'package:material_ui/material_ui.dart';
import 'package:visa_world_map/features/travel_documents/domain/entities/travel_document.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/visa_map_data.dart';
import 'package:visa_world_map/features/visa_map/presentation/pages/country_panel.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/countries_tab.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/documents_tab.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/plan_tab.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/timeline_tab.dart';
import 'package:visa_world_map/theme/app_theme.dart';

import '../../../../helpers/fixtures.dart';
import '../../../../helpers/golden.dart';
import '../../../../helpers/map_app.dart';
import '../../../../helpers/visa_data.dart';

final List<TravelDocument> _documents = [
  passportOf('IND', expiry: '2033-05-01'),
  visaOf('USA', expiry: '2027-02-14'),
  permitOf('DEU', expiry: '2026-11-30'),
];

/// The content of the panels without the glass: its blur may differ a little
/// between operating systems.
Future<void> main() async {
  final data = await shippedData();
  final view = readyMap(data, _documents);
  Widget list(Widget sliver) => CustomScrollView(slivers: [sliver]);

  for (final (name, panel) in [
    (
      'countries',
      list(
        CountriesTab(view: view, query: const None(), onQueryChanged: (_) {}),
      ),
    ),
    ('documents', list(DocumentsTab(view: view))),
    ('timeline', list(TimelineTab(view: view))),
    ('plan', list(PlanTab(view: view))),
    ('country', CountryPanel(code: Some(placeOf('MEX')))),
    // Compares visas.
    ('country_to_visit', CountryPanel(code: Some(placeOf('IRL')))),
  ]) {
    await goldenTest(
      name,
      fileName: 'panel_$name',
      builder: () => GoldenTestGroup(
        columns: 2,
        children: [
          GoldenTestScenario(name: 'standard', child: _screen(data, panel)),
          GoldenTestScenario(
            name: 'more contrast',
            child: _screen(data, panel, theme: AppTheme.highContrast()),
          ),
          GoldenTestScenario.withTextScaleFactor(
            name: '2x text',
            textScaler: const TextScaler.linear(2),
            child: _screen(data, panel),
          ),
          GoldenTestScenario(
            name: 'right to left',
            child: _screen(data, panel, direction: TextDirection.rtl),
          ),
        ],
      ),
    );
  }
}

Widget _screen(
  VisaMapData data,
  Widget panel, {
  ThemeData? theme,
  TextDirection direction = TextDirection.ltr,
}) => goldenScreen(
  withMapData(
    data,
    documents: _documents,
    child: Scaffold(body: panel),
  ),
  theme: theme,
  textDirection: direction,
);
