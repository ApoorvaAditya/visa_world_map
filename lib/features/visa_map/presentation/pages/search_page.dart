import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:material_ui/material_ui.dart';
import 'package:visa_world_map/design_system/drawer_scaffold.dart';
import 'package:visa_world_map/design_system/scroll_ink.dart';
import 'package:visa_world_map/features/places/presentation/l10n/place_names.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/map_view.dart';
import 'package:visa_world_map/features/visa_map/presentation/bloc/visa_map_bloc.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/country_row.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/place_search_field.dart';
import 'package:visa_world_map/l10n/l10n.dart';

/// Finds a country by its name, whatever the filters of the map say.
class SearchPage extends StatelessWidget {
  /// Creates the page.
  const new({super.key});

  @override
  Widget build(BuildContext context) => BlocBuilder<VisaMapBloc, VisaMapState>(
    builder: (context, state) => switch (state) {
      VisaMapLoading() || VisaMapFailed() => const SizedBox.shrink(),
      VisaMapReady(:final view) => _Search(view),
    },
  );
}

class _Search extends HookWidget {
  const new(this.view);

  final MapView view;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final names = context.placeNames;
    final query = useState('');
    // The keyboard is up whenever this page is, also after a country that was
    // opened from here.
    final focus = useFocusNode();
    final isOnTop = ModalRoute.of(context)?.isCurrent ?? true;
    useEffect(() {
      if (!isOnTop) return null;
      // A covered drawer takes no focus until it has been built again.
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (context.mounted) focus.requestFocus();
      });
      return null;
    }, [isOnTop]);
    final found = useMemoized(
      () => view.catalog.search(query.value, names: names, l10n: l10n),
      [view.catalog, query.value, names, l10n],
    );
    return Column(
      children: [
        DrawerBar(
          child: PlaceSearchField(
            focusNode: focus,
            onChanged: (text) => query.value = text,
          ),
        ),
        Expanded(
          child: ScrollInk(
            child: CustomScrollView(
              // Another word is another list, from its start.
              key: ValueKey(query.value),
              keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
              slivers: [
                CountryRows(places: found, view: view),
                SliverSafeArea(
                  top: false,
                  sliver: SliverToBoxAdapter(
                    child: SizedBox(
                      height: MediaQuery.viewInsetsOf(context).bottom,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
