import 'package:app_core/app_core.dart';
import 'package:app_url/app_url.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:visa_world_map/l10n/l10n.dart';

/// Opens [url] outside the app and says so when that fails.
Future<void> openLink(BuildContext context, HttpUrl url) async {
  final messenger = ScaffoldMessenger.of(context);
  final message = context.l10n.linkError;
  final result = await context.read<UrlService>().openWebLink(url);
  if (result.isLeft()) {
    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }
}
