# Voxora Mobile

Flutter client (Arabic and English) for Voxora, built on the RAG Knowledge Engine API: upload documents,
index them, and ask questions by text or voice, with streamed answers and their sources.

## Run

```bash
flutter pub get
flutter run --dart-define=API_BASE_URL=http://10.0.2.2:8000   # Android emulator
```

Debug builds use the local backend when `API_BASE_URL` is not given. A physical phone needs
the computer's address, e.g. `http://192.168.1.10` (the backend's Nginx on port 80).

| `--dart-define` | Meaning |
| --- | --- |
| `API_BASE_URL` | Backend address. **Required for release builds**; must be HTTPS. |
| `GOOGLE_SERVER_CLIENT_ID` | OAuth web client id, same value as the backend's `GOOGLE_CLIENT_ID`. The Google button is hidden without it. An Android OAuth client with the app id and signing SHA-1 must also exist in the same Google Cloud project. |

## Test

```bash
flutter analyze
flutter test
```

## Release (Android)

1. The application id is `com.abdwadi.knowledgeengine`; it cannot change after publishing.
2. Create a keystore and `android/key.properties` (both git-ignored; back them up safely):

   ```properties
   storeFile=/absolute/path/to/upload-keystore.jks
   storePassword=...
   keyAlias=upload
   keyPassword=...
   ```
3. `flutter build appbundle --dart-define=API_BASE_URL=https://your-api`

Without `key.properties` the release build is signed with the debug key and cannot be
published.

## Structure

- `lib/core`: networking (Dio, token refresh, retries, SSE), config, theme, localization
- `lib/features/<name>`: `data` (repositories) and `presentation` (pages, Riverpod notifiers)
