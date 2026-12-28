import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../../core/network/user_friendly_error.dart';
import '../../data/repositories/projects_repository.dart';
import '../../data/repositories/projects_api_repository.dart';
import 'recent_projects_provider.dart';

/// State for projects feature
class ProjectsState {
  final String projectInput;
  final bool isLoading;
  final String? errorMessage;
  final String? validationError;

  ProjectsState({
    this.projectInput = '',
    this.isLoading = false,
    this.errorMessage,
    this.validationError,
  });

  ProjectsState copyWith({
    String? projectInput,
    bool? isLoading,
    String? errorMessage,
    String? validationError,
  }) {
    return ProjectsState(
      projectInput: projectInput ?? this.projectInput,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage,
      validationError: validationError,
    );
  }
}

/// Async notifier for projects feature
class ProjectsNotifier extends AsyncNotifier<ProjectsState> {
  late ProjectsRepository repository;
  late ProjectsApiRepository apiRepository;

  @override
  Future<ProjectsState> build() async {
    final prefs = await SharedPreferences.getInstance();
    repository = ProjectsRepository(prefs: prefs);
    apiRepository = ProjectsApiRepository();
    return ProjectsState();
  }

  /// Update the project input field
  void updateProjectInput(String value) {
    state = AsyncValue.data(
      state.maybeWhen(
            data: (s) => s.copyWith(
              projectInput: value,
              validationError: null,
            ),
            orElse: () => ProjectsState(projectInput: value),
          ),
    );
  }

  /// Validate and open project
  /// Returns true if validation passes
  bool validateAndOpenProject() {
    final currentState = state.maybeWhen(
      data: (s) => s,
      orElse: () => ProjectsState(),
    );
    final input = currentState.projectInput.trim();

    // Check if empty
    if (input.isEmpty) {
      state = AsyncValue.data(
        currentState.copyWith(validationError: 'Enter a project number.'),
      );
      return false;
    }

    // Check if numeric
    final projectId = int.tryParse(input);
    if (projectId == null || projectId <= 0) {
      state = AsyncValue.data(
        currentState.copyWith(
          validationError: 'The project number must be 1 or more.',
        ),
      );
      return false;
    }

    // Valid - save to recent projects
    _saveToRecentProjects(projectId);
    return true;
  }

  /// Remember a project the user opened from a list, so it also shows in
  /// Recents. Safe to call repeatedly.
  Future<void> rememberProject(int projectId) async {
    if (projectId <= 0) return;
    await repository.addRecentProject(projectId);
    ref.invalidate(recentProjectsProvider);
  }

  /// Create a project with a server-chosen id. Returns its id, or null when it
  /// failed (the error is then shown on the page).
  Future<int?> createProject() async {
    final current = state.maybeWhen(
      data: (s) => s,
      orElse: () => ProjectsState(),
    );
    state = AsyncValue.data(current.copyWith(isLoading: true));
    try {
      final project = await apiRepository.createProject();
      await repository.addRecentProject(project.projectId);
      ref.invalidate(recentProjectsProvider);
      ref.invalidate(projectsListProvider);
      state = AsyncValue.data(current.copyWith(isLoading: false));
      return project.projectId;
    } catch (error) {
      state = AsyncValue.data(
        current.copyWith(
          isLoading: false,
          errorMessage: UserFriendlyError.message(
            error,
            fallback: 'Couldn’t create the project. Please try again.',
          ),
        ),
      );
      return null;
    }
  }

  /// Save project to recent projects list
  Future<void> _saveToRecentProjects(int projectId) async {
    final currentState = state.maybeWhen(
      data: (s) => s,
      orElse: () => ProjectsState(),
    );
    state = AsyncValue.data(
      currentState.copyWith(isLoading: true, errorMessage: null),
    );
    try {
      await repository.addRecentProject(projectId);
      ref.invalidate(recentProjectsProvider);
      state = AsyncValue.data(
        currentState.copyWith(isLoading: false),
      );
    } catch (e) {
      state = AsyncValue.data(
        currentState.copyWith(
          isLoading: false,
          errorMessage: 'Couldn’t save this project to Recents. Please try again.',
        ),
      );
    }
  }

  /// Delete a project on the backend and remove it from local recent projects.
  /// Returns `true` if delete succeeded, otherwise `false`.
  Future<bool> deleteProject(int projectId) async {
    if (projectId <= 0) return false;

    try {
      await apiRepository.deleteAllProjectFiles(projectId: projectId);
      await repository.removeRecentProject(projectId);
      ref.invalidate(recentProjectsProvider);
      ref.invalidate(projectsListProvider);
      return true;
    } catch (e) {
      final currentState = state.maybeWhen(
        data: (s) => s,
        orElse: () => ProjectsState(),
      );
      state = AsyncValue.data(
        currentState.copyWith(
          errorMessage: 'Couldn’t delete this project. Please try again.',
        ),
      );
      return false;
    }
  }

  /// Clear error messages
  void clearErrors() {
    final currentState = state.maybeWhen(
      data: (s) => s,
      orElse: () => ProjectsState(),
    );
    state = AsyncValue.data(
      currentState.copyWith(errorMessage: null, validationError: null),
    );
  }

  /// Reset the form
  void resetForm() {
    state = AsyncValue.data(ProjectsState());
  }
}

/// Provider for projects notifier
final projectsNotifierProvider =
    AsyncNotifierProvider<ProjectsNotifier, ProjectsState>(
  ProjectsNotifier.new,
);

/// Provider for SharedPreferences (dependency)
final sharedPreferencesProvider = FutureProvider<SharedPreferences>((ref) async {
  return SharedPreferences.getInstance();
});
