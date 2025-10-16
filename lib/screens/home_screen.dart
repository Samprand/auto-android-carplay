import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/radio_service.dart';
import '../widgets/player_controls.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Radio App'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Column(
        children: [
          const PlayerControls(),
          Expanded(
            child: Consumer<RadioService>(
              builder: (context, radioService, child) {
                return ListView.builder(
                  itemCount: radioService.stations.length,
                  itemBuilder: (context, index) {
                    final station = radioService.stations[index];
                    final isCurrentStation =
                        radioService.currentStation?.id == station.id;

                    return Card(
                      margin: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),
                      elevation: isCurrentStation ? 4 : 1,
                      color: isCurrentStation
                          ? Theme.of(context).colorScheme.primaryContainer
                          : null,
                      child: ListTile(
                        leading: CircleAvatar(
                          backgroundColor:
                              Theme.of(context).colorScheme.primary,
                          child: Icon(
                            _getIconForGenre(station.genre),
                            color: Colors.white,
                          ),
                        ),
                        title: Text(
                          station.name,
                          style: TextStyle(
                            fontWeight: isCurrentStation
                                ? FontWeight.bold
                                : FontWeight.normal,
                          ),
                        ),
                        subtitle: Text(
                          station.description ?? station.genre ?? '',
                        ),
                        trailing: isCurrentStation && radioService.isPlaying
                            ? const Icon(Icons.volume_up, color: Colors.green)
                            : const Icon(Icons.play_arrow),
                        onTap: () {
                          radioService.playStation(station);
                        },
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  IconData _getIconForGenre(String? genre) {
    switch (genre?.toLowerCase()) {
      case 'rock':
        return Icons.music_note;
      case 'jazz':
        return Icons.piano;
      case 'electronic':
        return Icons.graphic_eq;
      case 'country':
        return Icons.landscape;
      case 'news':
        return Icons.newspaper;
      default:
        return Icons.radio;
    }
  }
}
