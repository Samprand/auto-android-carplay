import 'radio_station.dart';

class SampleStations {
  static final List<RadioStation> stations = [
    RadioStation(
      id: '1',
      name: 'Radio Swiss Classic',
      streamUrl: 'http://stream.srg-ssr.ch/m/rsc_de/mp3_128',
      imageUrl: 'https://via.placeholder.com/300x300.png?text=Swiss+Classic',
      description: 'Classical music 24/7',
      genre: 'Classical',
    ),
    RadioStation(
      id: '2',
      name: 'Radio Swiss Jazz',
      streamUrl: 'https://current.stream.publicradio.org/current.aac',
      imageUrl: 'https://via.placeholder.com/300x300.png?text=Swiss+Jazz',
      description: 'Smooth jazz for relaxing moments',
      genre: 'Jazz',
    ),
    RadioStation(
      id: '3',
      name: 'Radio Paradise',
      streamUrl: 'http://stream.radioparadise.com/aac-320',
      imageUrl: 'https://via.placeholder.com/300x300.png?text=Radio+Paradise',
      description: 'Eclectic mix of music',
      genre: 'Eclectic',
    ),
    RadioStation(
      id: '4',
      name: 'Soma FM Groove Salad',
      streamUrl: 'https://ice2.somafm.com/groovesalad-128-mp3',
      imageUrl: 'https://via.placeholder.com/300x300.png?text=Groove+Salad',
      description: 'Ambient and downtempo grooves',
      genre: 'Electronic',
    ),
    RadioStation(
      id: '5',
      name: 'BBC World Service',
      streamUrl: 'http://stream.live.vc.bbcmedia.co.uk/bbc_world_service',
      imageUrl: 'https://via.placeholder.com/300x300.png?text=BBC+World',
      description: 'International news and current affairs',
      genre: 'News',
    ),
  ];
}
