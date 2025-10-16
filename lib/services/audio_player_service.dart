import 'package:audio_service/audio_service.dart';
import 'package:flutter/foundation.dart';
import 'package:just_audio/just_audio.dart';
import '../models/radio_station.dart';

class AudioPlayerService extends BaseAudioHandler with QueueHandler, SeekHandler {
  final _player = AudioPlayer();
  RadioStation? _currentStation;

  AudioPlayerService() {
    _init();
  }

  void _init() {
    // Listen to player state changes
    _player.playerStateStream.listen((playerState) {
      final isPlaying = playerState.playing;
      final processingState = playerState.processingState;

      if (processingState == ProcessingState.loading ||
          processingState == ProcessingState.buffering) {
        playbackState.add(playbackState.value.copyWith(
          controls: [
            MediaControl.stop,
          ],
          systemActions: const {
            MediaAction.stop,
          },
          processingState: AudioProcessingState.buffering,
        ));
      } else if (!isPlaying) {
        playbackState.add(playbackState.value.copyWith(
          controls: [
            MediaControl.play,
          ],
          systemActions: const {
            MediaAction.play,
          },
          processingState: AudioProcessingState.ready,
        ));
      } else if (processingState != ProcessingState.completed) {
        playbackState.add(playbackState.value.copyWith(
          controls: [
            MediaControl.pause,
            MediaControl.stop,
          ],
          systemActions: const {
            MediaAction.pause,
            MediaAction.stop,
          },
          processingState: AudioProcessingState.ready,
          playing: true,
        ));
      } else {
        playbackState.add(playbackState.value.copyWith(
          controls: [
            MediaControl.play,
          ],
          systemActions: const {
            MediaAction.play,
          },
          processingState: AudioProcessingState.completed,
        ));
      }
    });
  }

  @override
  Future<void> play() async {
    await _player.play();
  }

  @override
  Future<void> pause() async {
    await _player.pause();
  }

  @override
  Future<void> stop() async {
    await _player.stop();
    await super.stop();
  }

  Future<void> playStation(RadioStation station) async {
    _currentStation = station;

    // Update media item
    final mediaItem = MediaItem(
      id: station.id,
      album: station.genre ?? 'Radio',
      title: station.name,
      artist: station.description ?? 'Radio Station',
      artUri: station.imageUrl != null ? Uri.parse(station.imageUrl!) : null,
      duration: null, // Radio streams don't have duration
      playable: true,
    );

    this.mediaItem.add(mediaItem);

    try {
      await _player.setUrl(station.streamUrl);
      await play();
    } catch (e) {
      debugPrint('Error playing station: $e');
      playbackState.add(playbackState.value.copyWith(
        processingState: AudioProcessingState.error,
      ));
    }
  }

  RadioStation? get currentStation => _currentStation;

  @override
  Future<void> onTaskRemoved() async {
    await stop();
  }

  Future<void> dispose() async {
    await _player.dispose();
  }
}
