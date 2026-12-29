import 'package:flutter/material.dart';

import '../../../../core/widgets/project_page.dart';
import '../../../../l10n/l10n.dart';
import '../widgets/ask_view.dart';
import '../widgets/search_view.dart';

/// Two ways to look something up: a single answered question, or the matching
/// passages themselves.
class AskPage extends StatefulWidget {
  const AskPage({super.key, required this.projectId});
  final int projectId;

  @override
  State<AskPage> createState() => _AskPageState();
}

class _AskPageState extends State<AskPage> {
  bool _searching = false;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return ProjectPage(
      projectId: widget.projectId,
      title: l10n.askPageTitle,
      body: PageContent(
        children: [
          SegmentedButton<bool>(
            segments: [
              ButtonSegment(value: false, label: Text(l10n.modeAnswer)),
              ButtonSegment(value: true, label: Text(l10n.modePassages)),
            ],
            selected: {_searching},
            showSelectedIcon: false,
            onSelectionChanged: (value) =>
                setState(() => _searching = value.single),
          ),
          // Both stay alive so switching never loses a question or a result.
          Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              for (final (visible, view) in [
                (!_searching, AskView(projectId: widget.projectId)),
                (_searching, SearchView(projectId: widget.projectId)),
              ])
                Visibility(visible: visible, maintainState: true, child: view),
            ],
          ),
        ],
      ),
    );
  }
}
