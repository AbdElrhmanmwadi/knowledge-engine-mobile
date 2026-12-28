import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../../core/config/constants.dart';
import '../../../../core/models/project_file.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_icons.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/widgets/app_banner.dart';
import '../../../../core/widgets/section_card.dart';
import '../../../../core/widgets/skeleton.dart';
import '../../../../core/widgets/tone_avatar.dart';
import '../../../../l10n/l10n.dart';
import '../../../projects/presentation/providers/recent_projects_provider.dart';

/// The files already uploaded to the project.
class ProjectFilesCard extends ConsumerWidget {
  const ProjectFilesCard({super.key, required this.projectId});

  final int projectId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final files = ref.watch(projectFilesProvider(projectId));

    return SectionCard(
      plain: true,
      title: l10n.projectFiles,
      trailing: IconButton(
        tooltip: l10n.refresh,
        icon: const Icon(AppIcons.refresh),
        onPressed: files.isLoading
            ? null
            : () => ref.invalidate(projectFilesProvider(projectId)),
      ),
      child: files.when(
        loading: () => const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SkeletonBox(width: 220),
            SizedBox(height: AppSpacing.md),
            SkeletonBox(width: 180),
          ],
        ),
        error: (_, _) => AppBanner.error(
          l10n.couldNotLoadFiles,
          actionLabel: l10n.retry,
          onAction: () => ref.invalidate(projectFilesProvider(projectId)),
        ),
        data: (items) => items.isEmpty
            ? Text(
                l10n.noFilesInProject,
                style: context.text.bodyMedium?.copyWith(
                  color: context.colors.onSurfaceVariant,
                ),
              )
            : Column(
                children: [
                  for (final (index, file) in items.indexed) ...[
                    if (index > 0) const Divider(),
                    ProjectFileTile(file: file),
                  ],
                ],
              ),
      ),
    );
  }
}

/// One stored file: its name, size and upload date.
class ProjectFileTile extends StatelessWidget {
  const ProjectFileTile({
    super.key,
    required this.file,
    this.onTap,
    this.selected = false,
  });

  final ProjectFile file;
  final VoidCallback? onTap;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    final locale = Localizations.localeOf(context).toLanguageTag();
    final created = file.createdAt;
    final details = [
      if (file.fileSize > 0) formatFileSize(context.l10n, file.fileSize),
      if (created != null) DateFormat.yMMMd(locale).format(created.toLocal()),
    ].join(' · ');
    return ListTile(
      contentPadding: EdgeInsets.zero,
      minTileHeight: 76,
      leading: ToneAvatar(
        icon: AppIcons.file,
        // One colour per file type.
        seed: SupportedFileTypes.extensions.indexOf(
          '.${file.fileName.split('.').last.toLowerCase()}',
        ),
      ),
      title: Text(
        file.displayName,
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
        style: context.text.bodyLarge,
      ),
      subtitle: details.isEmpty ? null : Text(details),
      trailing: selected ? const Icon(AppIcons.done) : null,
      selected: selected,
      onTap: onTap,
    );
  }
}

String formatFileSize(AppLocalizations l10n, int bytes) {
  if (bytes < 1024) return l10n.sizeBytes('$bytes');
  final kilobytes = bytes / 1024;
  return kilobytes < 1024
      ? l10n.sizeKilobytes(kilobytes.toStringAsFixed(kilobytes < 10 ? 1 : 0))
      : l10n.sizeMegabytes((kilobytes / 1024).toStringAsFixed(1));
}
