import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/config/constants.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_icons.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/widgets/app_banner.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/section_card.dart';
import '../../../../core/widgets/skeleton.dart';
import '../../../../core/widgets/source_list.dart';
import '../../../../l10n/l10n.dart';
import '../../../../l10n/messages.dart';
import '../providers/rag_provider.dart';
import 'limit_field.dart';

/// Finds the passages of the documents that match a phrase.
class SearchView extends ConsumerWidget {
  const SearchView({super.key, required this.projectId});
  final int projectId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final state = ref.watch(ragStateProvider(projectId));
    final notifier = ref.read(ragNotifierProvider(projectId).notifier);
    final response = state.searchResponse;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SectionCard(
          title: l10n.searchKnowledge,
          subtitle: l10n.searchKnowledgeHint,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextField(
                enabled: !state.isSearching,
                textInputAction: TextInputAction.search,
                onChanged: notifier.updateSearchQuery,
                onSubmitted: (_) => notifier.performSearch(),
                decoration: InputDecoration(
                  labelText: l10n.searchQuery,
                  prefixIcon: const Icon(AppIcons.search),
                ),
              ),
              MoreOptions(
                title: l10n.options,
                children: [
                  LimitField(
                    label: l10n.resultLimit,
                    initialValue: state.searchLimit,
                    min: ValidationConstants.minSearchLimit,
                    max: ValidationConstants.maxSearchLimit,
                    enabled: !state.isBusy,
                    error: state.searchLimitError,
                    onChanged: notifier.updateSearchLimit,
                  ),
                ],
              ),
              if (state.searchErrorMessage case final error?) ...[
                AppBanner.error(localizeMessage(l10n, error)),
                const SizedBox(height: AppSpacing.md),
              ],
              AppButton(
                label: state.isSearching ? l10n.searching : l10n.search,
                loading: state.isSearching,
                onPressed: state.canSearch
                    ? () {
                        FocusScope.of(context).unfocus();
                        notifier.performSearch();
                      }
                    : null,
              ),
            ],
          ),
        ),
        if (state.isSearching) ...[
          const SizedBox(height: AppSpacing.lg),
          const SkeletonBox(height: 96, borderRadius: 12),
        ] else if (response != null) ...[
          const SizedBox(height: AppSpacing.lg),
          SectionCard(
            title: l10n.searchResultsTitle,
            subtitle: l10n.resultsForQuery(
              response.searchResults.length,
              response.query,
            ),
            child: response.searchResults.isEmpty
                ? Text(
                    l10n.noMatchingChunks,
                    style: context.text.bodyMedium?.copyWith(
                      color: context.colors.onSurfaceVariant,
                    ),
                  )
                : Column(
                    children: [
                      for (final (index, item)
                          in response.searchResults.indexed) ...[
                        if (index > 0) const SizedBox(height: AppSpacing.sm),
                        PassageBox(
                          text: item.text,
                          origin: [
                            '${index + 1}',
                            ?passageOrigin(l10n, item.metaData),
                          ].join(' · '),
                        ),
                      ],
                      MoreOptions(
                        title: l10n.technicalDetails,
                        icon: AppIcons.technical,
                        children: [
                          for (final (index, item)
                              in response.searchResults.indexed)
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                vertical: AppSpacing.xs,
                              ),
                              child: SelectableText(
                                [
                                  '${index + 1}',
                                  'score: ${item.score.toStringAsFixed(3)}',
                                  if (item.id != null) 'id: ${item.id}',
                                  for (final MapEntry(:key, :value)
                                      in item.metaData.entries)
                                    '$key: $value',
                                ].join(' · '),
                                textDirection: TextDirection.ltr,
                                style: context.text.bodySmall,
                              ),
                            ),
                        ],
                      ),
                    ],
                  ),
          ),
        ],
      ],
    );
  }
}
