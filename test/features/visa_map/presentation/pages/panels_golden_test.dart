import 'package:alchemist/alchemist.dart';
import 'package:app_core/app_core.dart';
import 'package:fast_immutable_collections/fast_immutable_collections.dart';
import 'package:fpdart/fpdart.dart';
import 'package:material_ui/material_ui.dart';
import 'package:visa_world_map/design_system/app_icon.dart';
import 'package:visa_world_map/design_system/drawer_scaffold.dart';
import 'package:visa_world_map/features/friends/domain/entities/friend.dart';
import 'package:visa_world_map/features/friends/presentation/pages/compare_page.dart';
import 'package:visa_world_map/features/travel_documents/domain/entities/travel_document.dart';
import 'package:visa_world_map/features/travel_documents/domain/repositories/i_demo_travel_documents_repository.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/visa_map_data.dart';
import 'package:visa_world_map/features/visa_map/domain/value_objects/access_status.dart';
import 'package:visa_world_map/features/visa_map/presentation/pages/country_panel.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/countries_tab.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/documents_tab.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/more_tab.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/plan_tab.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/status_filter.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/timeline_scrubber.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/timeline_tab.dart';
import 'package:visa_world_map/theme/app_theme.dart';

import '../../../../helpers/fixtures.dart';
import '../../../../helpers/golden.dart';
import '../../../../helpers/map_app.dart';
import '../../../../helpers/visa_data.dart';

final List<TravelDocument> _documents = [
  passportOf('IND', issued: '2023-05-02', expiry: '2033-05-01'),
  visaOf('USA', issued: '2017-02-15', expiry: '2027-02-14'),
  permitOf('DEU', expiry: '2026-11-30'),
];

final _friend = Friend(
  id: idOf('friend'),
  name: friendNameOf('Amara'),
  documents: NonEmptyList.of<TravelDocument>(
    passportOf('USA', expiry: '2031-05-01'),
  ),
);

final _other = Friend(
  id: idOf('other friend'),
  name: friendNameOf('Ben'),
  documents: NonEmptyList.of<TravelDocument>(passportOf('IND')),
);

/// The content of the panels without the glass: its blur may differ a little
/// between operating systems.
Future<void> main() async {
  final data = await shippedData();
  final view = readyMap(data, _documents);
  Widget list(Widget sliver) => CustomScrollView(slivers: [sliver]);

  for (final (name, panel) in [
    ('countries', list(CountriesTab(view: view))),
    ('documents', list(DocumentsTab(view: view))),
    (
      'timeline',
      TimelineTab(
        view: view,
        leading: DrawerIconButton(
          icon: AppIcons.back,
          label: 'Back',
          onPressed: () {},
        ),
      ),
    ),
    (
      'scrubber',
      SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: TimelineScrubber(view: view),
      ),
    ),
    (
      'filter',
      Align(
        alignment: Alignment.bottomCenter,
        child: StatusFilter(view: view.toggling(AccessStatus.noVisa)),
      ),
    ),
    (
      'more',
      list(
        MoreTab(
          onTimeline: () {},
          onPlan: () {},
          onTrip: () {},
          onFriends: () {},
          demo: DocumentsMode.stored,
          onDemoChanged: (_) {},
          onCopy: () {},
        ),
      ),
    ),
    ('plan', list(PlanTab(view: view))),
    ('friend', ComparePage({_friend.id, _other.id}.lock)),
    ('country', CountryPanel(code: Some(placeOf('MEX')))),
    // Compares visas.
    ('country_to_visit', CountryPanel(code: Some(placeOf('IRL')))),
  ]) {
    await goldenTest(
      name,
      fileName: 'panel_$name',
      // The flags that are pictures.
      pumpBeforeTest: precacheImages,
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
    friends: [_friend, _other],
    child: Scaffold(body: panel),
  ),
  theme: theme,
  textDirection: direction,
);
