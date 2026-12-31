import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:fpdart/fpdart.dart' hide State;
import 'package:material_ui/material_ui.dart';
import 'package:visa_world_map/design_system/adaptive_buttons.dart';
import 'package:visa_world_map/design_system/glass.dart';
import 'package:visa_world_map/design_system/grouped_list.dart';
import 'package:visa_world_map/features/friends/application/friend_exchange.dart';
import 'package:visa_world_map/features/friends/domain/value_objects/friend_name.dart';
import 'package:visa_world_map/features/friends/presentation/bloc/friends_bloc.dart';
import 'package:visa_world_map/features/friends/presentation/l10n/friends_presentation.dart';
import 'package:visa_world_map/features/visa_map/presentation/routes/map_route.dart';
import 'package:visa_world_map/l10n/l10n.dart';
import 'package:visa_world_map/theme/theme_context.dart';

/// Adds a friend from a name and the code they sent.
class FriendFormPage extends StatelessWidget {
  /// Creates the page.
  const new({super.key});

  @override
  Widget build(BuildContext context) =>
      GroupedPage(title: context.l10n.friendsAdd, children: const [_Form()]);
}

class _Form extends HookWidget {
  const new();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final exchange = context.read<FriendExchange>();
    final name = useTextEditingController();
    final code = useTextEditingController();
    final typedName = useValueListenable(name).text;
    final typedCode = useValueListenable(code).text;
    final friendName = FriendName.create(typedName).toOption();
    // Once per text: every reading gives the documents new ids.
    final read = useMemoized(() => exchange.read(typedCode), [typedCode]);
    final pasteError = useState<String?>(null);
    final saveError = useState<String?>(null);
    // Whether this form has asked for a friend to be added.
    final isSaving = useRef(false);

    final ready = context.select<FriendsBloc, bool>(
      (bloc) => bloc.state is FriendsReady,
    );
    final save = Option.Do(($) {
      final name = $(friendName);
      final documents = $(read.toOption());
      return FriendsEvent.added(name, documents);
    }).filter((_) => ready);

    Future<void> paste() async {
      pasteError.value = null;
      final result = await exchange.paste();
      if (!context.mounted) return;
      result.match(
        (failure) => pasteError.value = failure.message(l10n),
        (copied) => copied
            .filter((text) => text.isNotEmpty)
            .match(
              () => pasteError.value = l10n.friendsClipboardEmpty,
              (text) => code.text = text,
            ),
      );
    }

    final nameError = typedName.trim().isNotEmpty && friendName.isNone()
        ? l10n.friendsNameTooLong(FriendName.maxLength)
        : null;
    final codeError =
        pasteError.value ??
        (typedCode.trim().isEmpty
            ? null
            : read.match((failure) => failure.message(l10n), (_) => null));

    return BlocListener<FriendsBloc, FriendsState>(
      listener: (context, state) {
        if (!isSaving.value) return;
        if (state case FriendsReady(added: Some(value: final id))) {
          isSaving.value = false;
          // In place of the form, so that back leads to the friends.
          uncoverGlobe(context);
          CompareRoute.of([id]).pushReplacement(context);
        } else if (state case FriendsReady(failure: Some(value: final why))) {
          isSaving.value = false;
          saveError.value = why.message(l10n);
        }
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          GroupedSection(
            error: nameError,
            children: [
              _Field(
                controller: name,
                label: l10n.friendsName,
                textCapitalization: TextCapitalization.words,
              ),
            ],
          ),
          GroupedSection(
            error: codeError,
            children: [
              _Field(
                controller: code,
                label: l10n.friendsCode,
                isCode: true,
                onChanged: (_) => pasteError.value = null,
              ),
            ],
          ),
          Padding(
            padding: EdgeInsets.only(bottom: context.spacing.xl),
            child: AdaptiveButton(
              label: l10n.friendsPaste,
              emphasis: ButtonEmphasis.standard,
              onPressed: () => paste().ignore(),
            ),
          ),
          AdaptiveButton(
            label: l10n.saveButton,
            onPressed: save.match(
              () => null,
              (event) => () {
                isSaving.value = true;
                saveError.value = null;
                context.read<FriendsBloc>().add(event);
              },
            ),
          ),
          if (saveError.value case final error?)
            Padding(
              padding: EdgeInsets.all(context.spacing.md),
              child: Semantics(
                liveRegion: true,
                child: Text(
                  error,
                  style: context.textTheme.bodySmall?.copyWith(
                    color: context.colorScheme.error,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

/// A text field on a card of a form.
class _Field extends StatelessWidget {
  const new({
    required this.controller,
    required this.label,
    this.textCapitalization = TextCapitalization.none,
    this.isCode = false,
    this.onChanged,
  });

  final TextEditingController controller;
  final String label;
  final TextCapitalization textCapitalization;

  /// A code is long, and nothing in it is a word to correct.
  final bool isCode;

  final ValueChanged<String>? onChanged;

  @override
  Widget build(BuildContext context) => Padding(
    padding: EdgeInsets.symmetric(
      horizontal: context.spacing.md,
      vertical: context.spacing.xs,
    ),
    child: TextField(
      controller: controller,
      decoration: InputDecoration(labelText: label, border: InputBorder.none),
      textCapitalization: textCapitalization,
      autocorrect: false,
      enableSuggestions: !isCode,
      // Lines, so that a code pasted by hand keeps the words around it apart.
      keyboardType: isCode ? TextInputType.multiline : TextInputType.name,
      minLines: isCode ? 3 : 1,
      maxLines: isCode ? 6 : 1,
      onChanged: onChanged,
    ),
  );
}
