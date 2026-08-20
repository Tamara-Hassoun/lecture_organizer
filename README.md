# Smart Lecture Assistant — Desktop Flutter UI

This version is intentionally **English-only** and follows the dark premium desktop design:
- Dashboard
- My Lectures
- Upload New Lecture
- Record
- Whiteboard
- Notes & AI Summaries
- Search
- Calendar
- Settings
- Lecture Result / PDF Preview

The manual lecture-formatting editor was removed. The AI pipeline is represented as:
Audio + Whiteboard + Files -> extraction -> semantic similarity -> merge -> final PDF.

## Run

```bash
flutter pub get
flutter run -d windows
```

## Connect your existing model

The UI does not replace your model. The `Start Processing` action in `upload_screen.dart`
is the integration point for your existing backend/model. Replace its SnackBar with your
API call and navigate to the result screen when the generated PDF is ready.

The PDF generation integration is in `lib/services/pdf_service.dart`.
