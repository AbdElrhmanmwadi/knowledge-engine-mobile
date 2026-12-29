import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'files_notifier.dart';

final filesNotifierProvider =
    AsyncNotifierProvider.autoDispose.family<FilesNotifier, FilesState, int>(
  FilesNotifier.new,
);

final filesStateProvider = Provider.autoDispose.family<FilesState, int>((
  ref,
  projectId,
) {
  return ref.watch(filesNotifierProvider(projectId)).maybeWhen(
        data: (state) => state,
        orElse: () => FilesState.initial(projectId),
      );
});
