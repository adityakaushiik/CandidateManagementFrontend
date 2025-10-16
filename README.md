
# Candidate Management Frontend

A Flutter app that consumes the Candidate Management API and uses the Forui component library for UI.

## What's included
- Forui-based UI: header and bottom navigation, cards, buttons, badges
- Global HTTP interceptor that shows a loader at the absolute top
- Candidates page: paginated list, each candidate displayed in a nice card with key fields and skills
- Skills page: list of skills in cards with category and description
- Public Resume Upload page: allows a candidate to upload a resume (multipart/form-data) to be parsed
- Strongly-typed models via json_serializable and a simple service layer with Dio
- Provider for dependency injection and global loading state
- Widget test with a fake HTTP adapter

## Prerequisites
- Flutter SDK installed
- Windows: enable Developer Mode for symlink support (needed by some plugins). Open settings:
  start ms-settings:developers

## Setup
```cmd
cd C:\Users\dell\IdeaProjects\candidate_management_frontend
flutter pub get
:: Optional if you change models:
dart run build_runner build --delete-conflicting-outputs
```

## Run
- Start your API server and note the base URL (for example: http://localhost:8000)
- Run the app and pass the base URL to the app with a Dart define:
```cmd
flutter run --dart-define=API_BASE_URL=http://localhost:8000
```
You can target specific platforms/devices with `-d` (e.g. `-d chrome`, `-d windows`).

## Pages
- Candidates: Lists candidates in cards (name, email, phone, location, degree, experience, skills)
- Skills: Lists skills with category badges and descriptions
- Upload Resume: Public page to choose a file and upload it to /api/resume/parse

## Implementation details
- UI components come from Forui (v0.16.0) where applicable: header/footer containers (FCard), buttons (FButton), badges (FBadge), and content layout.
- HTTP via Dio with an interceptor that toggles a global LoadingProvider; a thin linear loader is displayed at the very top while requests are in flight.
- Models map API snake_case fields to Dart camelCase via JsonKey.
- Service classes encapsulate API calls and parsing.

## Testing
```cmd
flutter test
```
Tests use a fake Dio adapter to avoid real network calls.

## Configuration
- API base URL is provided via `--dart-define=API_BASE_URL=...`. Default is `http://localhost:8000` if not provided.

## Next steps (optional)
- Add create/update forms for candidates and skills using Forui inputs
- Add filtering/sorting controls on list pages
- Improve error and empty states with Forui alerts
- Add pagination controls and infinite scrolling

