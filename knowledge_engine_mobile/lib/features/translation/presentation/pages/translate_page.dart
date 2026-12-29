import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/widgets/project_page.dart';
import '../../../../l10n/l10n.dart';
import '../providers/translation_provider.dart';
import '../widgets/find_translation_card.dart';
import '../widgets/new_translation_card.dart';
import '../widgets/translation_status_card.dart';

/// Translate a file of the project and follow the translation.
class TranslatePage extends ConsumerWidget {
  const TranslatePage({
    super.key,
    required this.projectId,
    this.onAddDocuments,
  });

  final int projectId;

  /// Leads to the documents when the project has no file to translate.
  final VoidCallback? onAddDocuments;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final hasStatus = ref.watch(
      translationStateProvider(projectId).select((s) => s.hasVisibleStatusCard),
    );
    return ProjectPage(
      projectId: projectId,
      title: context.l10n.navTranslate,
      body: PageContent(
        children: [
          if (hasStatus) TranslationStatusCard(projectId: projectId),
          NewTranslationCard(
            projectId: projectId,
            onAddDocuments: onAddDocuments,
          ),
          FindTranslationCard(projectId: projectId),
        ],
      ),
    );
  }
}
