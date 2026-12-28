import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/config/constants.dart';
import '../../../../core/models/project_file.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_icons.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/widgets/app_banner.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/empty_state.dart';
import '../../../../core/widgets/section_card.dart';
import '../../../../l10n/l10n.dart';
import '../../../../l10n/messages.dart';
import '../../../files/presentation/widgets/project_files_card.dart';
import '../../../projects/presentation/providers/recent_projects_provider.dart';
import '../providers/translation_provider.dart';
import 'language_names.dart';

/// Which file, from which language, to which language.
class NewTranslationCard extends ConsumerWidget {
  const NewTranslationCard({
    super.key,
    required this.projectId,
    this.onAddDocuments,
  });

  final int projectId;
  final VoidCallback? onAddDocuments;

  Future<void> _pickFile(BuildContext context, WidgetRef ref) async {
    // Files may have been added since the list was last loaded.
    ref.invalidate(projectFilesProvider(projectId));
    final name = await showModalBottomSheet<String>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (_) => _FileSheet(
        projectId: projectId,
        selected: ref.read(translationStateProvider(projectId)).fileIdInput,
        onAddDocuments: onAddDocuments,
      ),
    );
    if (name != null) {
      ref.read(translationNotifierProvider(projectId).notifier)
          .updateFileId(name);
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final state = ref.watch(translationStateProvider(projectId));
    final notifier = ref.read(translationNotifierProvider(projectId).notifier);
    final file = state.fileIdInput.trim();
    final error = state.fileIdError ?? state.creationError;

    Widget language(String label, String value, ValueChanged<String> update) =>
        DropdownButtonFormField<String>(
          icon: const Icon(AppIcons.expand),
          // Rebuilt when the stored languages arrive after the first frame.
          key: ValueKey('$label$value'),
          initialValue: value,
          isExpanded: true,
          decoration: InputDecoration(labelText: label),
          items: [
            for (final code in LanguageCodes.getCodes())
              DropdownMenuItem(
                value: code,
                child: Text(languageName(l10n, code)),
              ),
          ],
          onChanged: state.isCreatingJob
              ? null
              : (code) {
                  if (code != null) update(code);
                },
        );

    return SectionCard(
      title: l10n.translateFile,
      subtitle: l10n.translateFileHint,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (file.isEmpty)
            AppButton(
              label: l10n.chooseFile,
              icon: AppIcons.documents,
              kind: AppButtonKind.secondary,
              onPressed:
                  state.isCreatingJob ? null : () => _pickFile(context, ref),
            )
          else
            Row(
              children: [
                Icon(
                  AppIcons.file,
                  color: context.colors.onSurfaceVariant,
                ),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: Text(
                    ProjectFile.displayNameOf(file),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: context.text.titleSmall,
                  ),
                ),
                TextButton(
                  onPressed: state.isCreatingJob
                      ? null
                      : () => _pickFile(context, ref),
                  child: Text(l10n.change),
                ),
              ],
            ),
          const SizedBox(height: AppSpacing.lg),
          language(
            l10n.sourceLanguage,
            state.sourceLang,
            notifier.updateSourceLang,
          ),
          const SizedBox(height: AppSpacing.lg),
          language(
            l10n.targetLanguage,
            state.targetLang,
            notifier.updateTargetLang,
          ),
          const SizedBox(height: AppSpacing.lg),
          if (error != null) ...[
            AppBanner.error(localizeMessage(l10n, error)),
            const SizedBox(height: AppSpacing.md),
          ],
          AppButton(
            label:
                state.isCreatingJob ? l10n.startingTranslation : l10n.translate,
            loading: state.isCreatingJob,
            onPressed: state.canCreate ? notifier.createTranslationJob : null,
          ),
        ],
      ),
    );
  }
}

class _FileSheet extends ConsumerWidget {
  const _FileSheet({
    required this.projectId,
    required this.selected,
    this.onAddDocuments,
  });

  final int projectId;
  final String selected;
  final VoidCallback? onAddDocuments;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final files = ref.watch(projectFilesProvider(projectId));

    return DraggableScrollableSheet(
      expand: false,
      initialChildSize: 0.6,
      minChildSize: 0.3,
      maxChildSize: 0.95,
      builder: (context, controller) => ListView(
        controller: controller,
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.lg,
          0,
          AppSpacing.lg,
          AppSpacing.xl,
        ),
        children: [
          Semantics(
            header: true,
            child: Text(
              l10n.selectFileToTranslate,
              style: context.text.titleLarge,
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          ...files.when(
            loading: () => const [
              Padding(
                padding: EdgeInsets.all(AppSpacing.xl),
                child: Center(child: CircularProgressIndicator()),
              ),
            ],
            error: (_, _) => [
              AppBanner.error(
                l10n.couldNotLoadFiles,
                actionLabel: l10n.retry,
                onAction: () =>
                    ref.invalidate(projectFilesProvider(projectId)),
              ),
            ],
            data: (items) => [
              if (items.isEmpty)
                Center(
                  child: EmptyState(
                    icon: AppIcons.addFile,
                    title: l10n.noFilesInProject,
                    action: onAddDocuments == null
                        ? null
                        : AppButton(
                            label: l10n.addDocument,
                            onPressed: () {
                              Navigator.of(context).pop();
                              onAddDocuments!();
                            },
                          ),
                  ),
                ),
              for (final file in items)
                ProjectFileTile(
                  file: file,
                  selected: file.fileName == selected,
                  onTap: () => Navigator.of(context).pop(file.fileName),
                ),
            ],
          ),
        ],
      ),
    );
  }
}
