import 'package:flutter/material.dart';

import '../../../../core/theme/brand_colors.dart';
import '../../../../l10n/l10n.dart';
import '../../../agent/presentation/pages/agent_chat_page.dart';
import '../../../files/presentation/pages/files_page.dart';
import '../../../rag/presentation/pages/ask_page.dart';
import '../../../translation/presentation/pages/translate_page.dart';
import '../../../voice/presentation/pages/voice_page.dart';

/// The sections of a project, in the order of the navigation bar.
enum ProjectSection { chat, documents, ask, voice, translate }

/// An open project: one section at a time, with navigation between them.
///
/// A section is built on its first visit and then kept, so an upload, an
/// answer or a half-written question survives switching to another one.
class DashboardPage extends StatefulWidget {
  const DashboardPage({
    super.key,
    required this.projectId,
    this.initialSection = ProjectSection.chat,
  });

  final int projectId;
  final ProjectSection initialSection;

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  late ProjectSection _section = widget.initialSection;
  late final Set<ProjectSection> _visited = {_section};

  void _show(ProjectSection section) {
    FocusManager.instance.primaryFocus?.unfocus();
    setState(() {
      _section = section;
      _visited.add(section);
    });
  }

  Widget _page(ProjectSection section) => switch (section) {
    ProjectSection.chat => AgentChatPage(
      projectId: widget.projectId,
      onAddDocuments: () => _show(ProjectSection.documents),
    ),
    ProjectSection.documents => FilesPage(projectId: widget.projectId),
    ProjectSection.ask => AskPage(projectId: widget.projectId),
    ProjectSection.voice => VoicePage(
      projectId: widget.projectId,
      visible: _section == ProjectSection.voice,
    ),
    ProjectSection.translate => TranslatePage(
      projectId: widget.projectId,
      onAddDocuments: () => _show(ProjectSection.documents),
    ),
  };

  (IconData, IconData, String) _destination(ProjectSection section) {
    final l10n = context.l10n;
    return switch (section) {
      ProjectSection.chat => (
        Icons.chat_bubble_outline_rounded,
        Icons.chat_bubble_rounded,
        l10n.navChat,
      ),
      ProjectSection.documents => (
        Icons.folder_outlined,
        Icons.folder_rounded,
        l10n.documents,
      ),
      ProjectSection.ask => (
        Icons.manage_search_rounded,
        Icons.manage_search_rounded,
        l10n.navAsk,
      ),
      ProjectSection.voice => (
        Icons.mic_none_rounded,
        Icons.mic_rounded,
        l10n.navVoice,
      ),
      ProjectSection.translate => (
        Icons.translate_rounded,
        Icons.translate_rounded,
        l10n.navTranslate,
      ),
    };
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    // Tablets and phones on their side have width to spare but little height.
    final useRail = size.width >= 720 || size.width > size.height * 1.2;

    final isRtl = Directionality.of(context) == TextDirection.rtl;

    final body = IndexedStack(
      index: _section.index,
      sizing: StackFit.expand,
      children: [
        for (final section in ProjectSection.values)
          if (_visited.contains(section))
            _page(section)
          else
            const SizedBox.shrink(),
      ],
    );

    return PopScope(
      canPop: _section == widget.initialSection,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _show(widget.initialSection);
      },
      child: Scaffold(
        body: useRail
            ? Row(
                children: [
                  ColoredBox(
                    color: context.brand.field,
                    child: SafeArea(
                      left: !isRtl,
                      right: isRtl,
                      child: NavigationRail(
                        scrollable: true,
                        labelType: NavigationRailLabelType.all,
                        selectedIndex: _section.index,
                        onDestinationSelected: (index) =>
                            _show(ProjectSection.values[index]),
                        destinations: [
                          for (final section in ProjectSection.values)
                            if (_destination(section) case (
                              final icon,
                              final selected,
                              final label,
                            ))
                              NavigationRailDestination(
                                icon: Icon(icon),
                                selectedIcon: Icon(selected),
                                label: Text(label),
                              ),
                        ],
                      ),
                    ),
                  ),
                  Expanded(
                    // The rail already keeps clear of the notch on its side.
                    child: MediaQuery.removePadding(
                      context: context,
                      removeLeft: !isRtl,
                      removeRight: isRtl,
                      child: body,
                    ),
                  ),
                ],
              )
            : body,
        bottomNavigationBar: useRail
            ? null
            : DecoratedBox(
                decoration: BoxDecoration(
                  border: Border(
                    top: BorderSide(color: Theme.of(context).dividerColor),
                  ),
                ),
                child: NavigationBar(
                  selectedIndex: _section.index,
                  onDestinationSelected: (index) =>
                      _show(ProjectSection.values[index]),
                  destinations: [
                    for (final section in ProjectSection.values)
                      if (_destination(section) case (
                        final icon,
                        final selected,
                        final label,
                      ))
                        NavigationDestination(
                          icon: Icon(icon),
                          selectedIcon: Icon(selected),
                          label: label,
                        ),
                  ],
                ),
              ),
      ),
    );
  }
}
