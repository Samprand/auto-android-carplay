# Radio App - Android Auto & CarPlay Test Project

A Flutter radio app designed to test Android Auto and CarPlay integration. This project demonstrates how to build a media app that works seamlessly with in-car entertainment systems.

## Features

- Stream radio stations
- Android Auto support via `audio_service`
- CarPlay support via `flutter_carplay`
- Background audio playback
- Media controls and notifications
- Sample radio stations for testing

## Architecture

### iOS / CarPlay
- Uses `flutter_carplay` for CarPlay UI
- Uses `audio_session` for audio management
- Uses `just_audio` for audio playback
- Background audio mode enabled

### Android / Android Auto
- Uses `audio_service` to implement MediaBrowserService
- Uses `audio_session` for audio management
- Uses `just_audio` for audio playback
- MediaSession for Android Auto integration

## Project Structure

```
lib/
├── models/
│   ├── radio_station.dart       # Radio station data model
│   └── sample_stations.dart     # Sample radio stations
├── services/
│   ├── audio_player_service.dart # Audio playback handler
│   ├── radio_service.dart        # Main radio service with state management
│   └── carplay_service.dart      # CarPlay integration (iOS)
├── screens/
│   └── home_screen.dart          # Main app screen
├── widgets/
│   └── player_controls.dart      # Playback controls widget
└── main.dart                     # App entry point
```

## Setup Instructions

### Prerequisites

1. Flutter SDK 3.5.2 or higher
2. For iOS: Xcode 14+ and an Apple Developer account
3. For Android: Android Studio with SDK 21+

### Installation

1. Clone the repository
2. Install dependencies:
   ```bash
   flutter pub get
   ```

### iOS Setup

#### 1. CarPlay Entitlement

You'll need to request CarPlay entitlement from Apple:

1. Go to [Apple Developer Portal](https://developer.apple.com/)
2. Navigate to Certificates, Identifiers & Profiles
3. Request CarPlay capability for your app
4. Add the entitlement to your provisioning profile

The project includes `ios/Runner/Runner.entitlements` with:
- `com.apple.developer.carplay-audio` - Required for audio apps
- `com.apple.developer.playable-content` - Required for media browsing

#### 2. Info.plist Configuration

Already configured in `ios/Runner/Info.plist`:
- Background audio mode enabled
- Network security settings for streaming

#### 3. Build and Run

```bash
flutter run -d ios
```

### Android Setup

#### 1. Permissions

Already configured in `AndroidManifest.xml`:
- `INTERNET` - For streaming
- `WAKE_LOCK` - Keep device awake during playback
- `FOREGROUND_SERVICE` - Background playback
- `FOREGROUND_SERVICE_MEDIA_PLAYBACK` - Media playback service

#### 2. Android Auto Configuration

The project includes:
- `automotive_app_desc.xml` declaring media support
- MediaBrowserService configuration
- MediaButtonReceiver for playback controls

#### 3. Build and Run

```bash
flutter run -d android
```

## Testing

### Testing on Physical Device

#### iOS (CarPlay)
1. Use a physical iPhone with iOS 14+
2. Connect to a CarPlay-enabled vehicle or use CarPlay Simulator
3. For testing without a car:
   - Use Xcode's CarPlay simulator
   - Enable Developer mode in CarPlay settings

#### Android (Android Auto)
1. Install Android Auto app on your Android device
2. Enable Developer mode in Android Auto:
   - Go to Settings > About
   - Tap version 10 times to enable developer mode
   - Enable "Unknown sources" in developer settings
3. Connect to a compatible car or use Android Auto Desktop Head Unit (DHU):

```bash
# Install DHU
sdkmanager --install "platforms;android-33"
adb forward tcp:5277 tcp:5277

# Run your app and then start DHU
```

### Testing Radio Streams

The app comes with 5 sample radio stations configured in `lib/models/sample_stations.dart`. You can modify these with real streaming URLs:

```dart
RadioStation(
  id: '1',
  name: 'Your Station Name',
  streamUrl: 'https://your-stream-url.com/stream.mp3',
  imageUrl: 'https://your-image-url.com/logo.png',
  description: 'Station description',
  genre: 'Genre',
)
```

## Key Dependencies

- `audio_session: ^0.1.21` - Audio session management
- `audio_service: ^0.18.15` - Background audio service (Android Auto)
- `just_audio: ^0.9.40` - Audio playback
- `flutter_carplay: ^1.0.3` - CarPlay integration (iOS)
- `provider: ^6.1.2` - State management

## Usage

### In-App

1. Launch the app
2. Select a radio station from the list
3. Use playback controls to play/pause/stop
4. The app continues playing in the background

### In CarPlay (iOS)

1. Connect your iPhone to CarPlay
2. Find the Radio App in CarPlay interface
3. Browse available stations
4. Select a station to play
5. Controls appear on CarPlay screen and lock screen

### In Android Auto

1. Connect your Android device to Android Auto
2. Open Android Auto interface
3. Navigate to media apps
4. Select the Radio App
5. Browse and play stations
6. Controls appear in Android Auto and notifications

## Customization

### Adding Real Radio Streams

Edit `lib/models/sample_stations.dart` to add your radio streams:

```dart
static final List<RadioStation> stations = [
  RadioStation(
    id: 'unique-id',
    name: 'Station Name',
    streamUrl: 'https://stream-url.com/live.mp3',
    imageUrl: 'https://logo-url.com/image.png',
    description: 'Station description',
    genre: 'Genre',
  ),
  // Add more stations...
];
```

### Modifying UI

- Main screen: `lib/screens/home_screen.dart`
- Player controls: `lib/widgets/player_controls.dart`
- CarPlay UI: `lib/services/carplay_service.dart`

### Changing App Icon

Replace icons in:
- iOS: `ios/Runner/Assets.xcassets/AppIcon.appiconset/`
- Android: `android/app/src/main/res/mipmap-*/`

## Troubleshooting

### iOS Issues

**CarPlay not showing:**
- Ensure you have the CarPlay entitlement from Apple
- Check that Runner.entitlements is included in your Xcode project
- Verify background audio mode is enabled in Info.plist

**Audio not playing:**
- Check audio session configuration
- Verify stream URLs are accessible
- Check iOS console logs for errors

### Android Issues

**Android Auto not detecting app:**
- Verify automotive_app_desc.xml is in the correct location
- Check that MediaBrowserService is properly configured
- Enable developer mode in Android Auto settings

**Background playback stops:**
- Verify FOREGROUND_SERVICE permissions
- Check that audio service is properly initialized
- Review Android logs for service crashes

### General Issues

**Streams not playing:**
- Test stream URLs in a browser
- Check internet connectivity
- Verify URLs use HTTPS (or configure NSAppTransportSecurity for HTTP)
- Some streams may require specific headers or authentication

**Build errors:**
- Run `flutter clean && flutter pub get`
- Check that all dependencies are compatible
- Verify Android minSdk is set to 21 or higher

## Important Notes

### Apple CarPlay

- You MUST have CarPlay entitlement from Apple to test on real devices
- CarPlay apps require approval before App Store submission
- Test thoroughly with CarPlay Simulator before requesting entitlement

### Android Auto

- Test with Android Auto DHU during development
- Follow Android Auto design guidelines for media apps
- Ensure your app passes Android Auto quality checks

### Streaming

- Always use HTTPS streams when possible
- Test streams for reliability and latency
- Consider adaptive streaming for better performance
- Implement proper error handling for network issues

## Resources

- [Flutter CarPlay Package](https://pub.dev/packages/flutter_carplay)
- [Audio Service Package](https://pub.dev/packages/audio_service)
- [Audio Session Package](https://pub.dev/packages/audio_session)
- [Apple CarPlay Documentation](https://developer.apple.com/carplay/)
- [Android Auto Documentation](https://developer.android.com/training/cars)
- [Android Auto Desktop Head Unit](https://developer.android.com/training/cars/testing)

## License

This is a test project for demonstration purposes.

## Contributing

This is a test project. Feel free to use it as a starting point for your own radio app!
