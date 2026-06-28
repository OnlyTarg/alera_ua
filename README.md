# Alera UA

A Flutter application for monitoring air raid alerts in Ukraine.

## Features

* 🗺️ Interactive map with active air raid alerts
* 📍 Region-based alert status lookup
* 🔄 Refresh current alert information
* 🎨 Modern Material 3 interface
* 🧱 Clean Architecture + BLoC (Cubit)

## Tech Stack

* Flutter
* flutter_bloc
* Dio
* GoRouter
* Google Fonts

## Run

```bash
flutter pub get

flutter run \
  --dart-define=ALERTS_API_TOKEN=YOUR_API_TOKEN
```

Replace `YOUR_API_TOKEN` with your API token.
