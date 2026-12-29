import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/widgets/app_banner.dart';
import '../../../../core/widgets/project_page.dart';
import '../../../../l10n/l10n.dart';
import '../../../../l10n/messages.dart';
import '../providers/files_provider.dart';
import '../widgets/activity_log.dart';
import '../widgets/add_document_card.dart';
import '../widgets/project_files_card.dart';

/// Documents of a project: add one, and see the ones already there.
class FilesPage extends ConsumerStatefulWidget {
  const FilesPage({super.key, required this.projectId});
  final int projectId;

  @override
  ConsumerState<FilesPage> createState() => _FilesPageState();
}

class _FilesPageState extends ConsumerState<FilesPage> {
  final _scrollController = ScrollController();

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  /// The error banner sits at the top, so bring it into view when an action
  /// further down the page fails.
  void _showErrorBanner() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || !_scrollController.hasClients) return;
      _scrollController.animateTo(
        0,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = filesStateProvider(widget.projectId);
    final error = ref.watch(provider.select((s) => s.errorMessage));
    ref.listen(provider.select((s) => s.errorMessage), (_, message) {
      if (message != null) _showErrorBanner();
    });

    return ProjectPage(
      projectId: widget.projectId,
      title: context.l10n.documents,
      body: PageContent(
        controller: _scrollController,
        children: [
          if (error != null)
            AppBanner.error(localizeMessage(context.l10n, error)),
          AddDocumentCard(projectId: widget.projectId),
          ProjectFilesCard(projectId: widget.projectId),
          ActivityLog(projectId: widget.projectId),
        ],
      ),
    );
  }
}
