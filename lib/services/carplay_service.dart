import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter_carplay/flutter_carplay.dart';
import '../models/radio_station.dart';
import 'radio_service.dart';

class CarPlayService {
  final RadioService radioService;

  CarPlayService(this.radioService);

  Future<void> initialize() async {
    if (!Platform.isIOS) return;

    try {
      // Set root template
      final listTemplate = CPListTemplate(
        sections: [
          CPListSection(
            items: radioService.stations.map((station) {
              return CPListItem(
                text: station.name,
                detailText: station.description ?? station.genre ?? '',
                onPress: (complete, self) async {
                  await radioService.playStation(station);
                  complete();
                  _updateNowPlayingTemplate(station);
                },
              );
            }).toList(),
            header: 'Radio Stations',
          ),
        ],
        title: 'Radio App',
        systemIcon: 'antenna.radiowaves.left.and.right',
        showsTabBadge: false,
      );

      FlutterCarplay.setRootTemplate(
        rootTemplate: listTemplate,
        animated: true,
      );
    } catch (e) {
      debugPrint('Error initializing CarPlay: $e');
    }
  }

  void _updateNowPlayingTemplate(RadioStation station) {
    // Update now playing info - this is handled by audio_service
    // The system will automatically show the now playing interface
  }

  Future<void> dispose() async {
    // Clean up if needed
  }
}
