import 'package:flutter/foundation.dart';
import 'package:audio_service/audio_service.dart';
import 'package:audio_session/audio_session.dart';
import '../models/radio_station.dart';
import '../models/sample_stations.dart';
import 'audio_player_service.dart';

class RadioService extends ChangeNotifier {
  AudioPlayerService? _audioHandler;
  final List<RadioStation> _stations = SampleStations.stations;
  RadioStation? _currentStation;
  bool _isPlaying = false;
  bool _isInitialized = false;

  List<RadioStation> get stations => _stations;
  RadioStation? get currentStation => _currentStation;
  bool get isPlaying => _isPlaying;
  bool get isInitialized => _isInitialized;
  AudioPlayerService? get audioHandler => _audioHandler;

  Future<void> initialize() async {
    if (_isInitialized) return;

    try {
      // Initialize audio session
      final session = await AudioSession.instance;
      await session.configure(const AudioSessionConfiguration.music());

      // Initialize audio service
      _audioHandler = await AudioService.init(
        builder: () => AudioPlayerService(),
        config: const AudioServiceConfig(
          androidNotificationChannelId: 'com.radioapp.auto_android_carplay.channel.audio',
          androidNotificationChannelName: 'Radio Playback',
          androidNotificationOngoing: true,
          androidNotificationIcon: 'mipmap/ic_launcher',
          androidShowNotificationBadge: true,
        ),
      );

      // Listen to playback state
      _audioHandler?.playbackState.listen((state) {
        _isPlaying = state.playing;
        notifyListeners();
      });

      // Listen to media item changes
      _audioHandler?.mediaItem.listen((item) {
        if (item != null) {
          _currentStation = _stations.firstWhere(
            (station) => station.id == item.id,
            orElse: () => _currentStation!,
          );
          notifyListeners();
        }
      });

      _isInitialized = true;
      notifyListeners();
    } catch (e) {
      debugPrint('Error initializing radio service: $e');
      // Even on error, mark as initialized to prevent retry loops
      _isInitialized = true;
    }
  }

  Future<void> playStation(RadioStation station) async {
    if (!_isInitialized) {
      await initialize();
    }

    _currentStation = station;
    await _audioHandler?.playStation(station);
    notifyListeners();
  }

  Future<void> play() async {
    if (_currentStation != null) {
      await _audioHandler?.play();
    }
  }

  Future<void> pause() async {
    await _audioHandler?.pause();
  }

  Future<void> stop() async {
    await _audioHandler?.stop();
    _currentStation = null;
    notifyListeners();
  }

  @override
  void dispose() {
    _audioHandler?.dispose();
    super.dispose();
  }
}
