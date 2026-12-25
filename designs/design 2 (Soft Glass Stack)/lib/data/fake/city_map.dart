import 'package:latlong2/latlong.dart';

import '../../core/geo.dart';
import '../models/stop.dart';

/// Known places between Algiers and Boumerdès and the roads joining them.
/// Positions are approximate and roads are simplified.
abstract final class CityMap {
  static const places = [
    Stop(
      id: 'grande-poste',
      names: {'en': 'Grande Poste', 'ar': 'البريد المركزي'},
      position: LatLng(36.7727, 3.0588),
    ),
    Stop(
      id: 'martyrs',
      names: {
        'en': 'Martyrs Square',
        'fr': 'Place des Martyrs',
        'ar': 'ساحة الشهداء',
      },
      position: LatLng(36.7853, 3.0606),
    ),
    Stop(
      id: 'bab-el-oued',
      names: {'en': 'Bab El Oued', 'ar': 'باب الوادي'},
      position: LatLng(36.7920, 3.0500),
    ),
    Stop(
      id: 'el-biar',
      names: {'en': 'El Biar', 'ar': 'الأبيار'},
      position: LatLng(36.7685, 3.0300),
    ),
    Stop(
      id: 'ben-aknoun',
      names: {'en': 'Ben Aknoun', 'ar': 'بن عكنون'},
      position: LatLng(36.7560, 3.0110),
    ),
    Stop(
      id: 'hydra',
      names: {'en': 'Hydra', 'ar': 'حيدرة'},
      position: LatLng(36.7445, 3.0360),
    ),
    Stop(
      id: 'bir-mourad-rais',
      names: {'en': 'Bir Mourad Raïs', 'ar': 'بئر مراد رايس'},
      position: LatLng(36.7340, 3.0500),
    ),
    Stop(
      id: 'belouizdad',
      names: {'en': 'Belouizdad', 'ar': 'بلوزداد'},
      position: LatLng(36.7560, 3.0660),
    ),
    Stop(
      id: 'maqam',
      names: {
        'en': 'Martyrs Memorial',
        'fr': 'Maqam Echahid',
        'ar': 'مقام الشهيد',
      },
      position: LatLng(36.7458, 3.0697),
    ),
    Stop(
      id: 'kouba',
      names: {'en': 'Kouba', 'ar': 'القبة'},
      position: LatLng(36.7270, 3.0860),
    ),
    Stop(
      id: 'hussein-dey',
      names: {'en': 'Hussein Dey', 'ar': 'حسين داي'},
      position: LatLng(36.7390, 3.1000),
    ),
    Stop(
      id: 'kharouba',
      names: {
        'en': 'Kharouba bus station',
        'fr': 'Gare routière Kharouba',
        'ar': 'محطة الخروبة',
      },
      position: LatLng(36.7350, 3.1180),
    ),
    Stop(
      id: 'el-harrach',
      names: {'en': 'El Harrach', 'ar': 'الحراش'},
      position: LatLng(36.7170, 3.1370),
    ),
    Stop(
      id: 'bab-ezzouar',
      names: {'en': 'Bab Ezzouar', 'ar': 'باب الزوار'},
      position: LatLng(36.7120, 3.1810),
    ),
    Stop(
      id: 'dar-el-beida',
      names: {'en': 'Dar El Beïda', 'ar': 'الدار البيضاء'},
      position: LatLng(36.7130, 3.2120),
    ),
    Stop(
      id: 'airport',
      names: {
        'en': 'Algiers Airport',
        'fr': "Aéroport d'Alger",
        'ar': 'مطار الجزائر',
      },
      position: LatLng(36.6975, 3.2070),
    ),
    Stop(
      id: 'rouiba',
      names: {'en': 'Rouïba', 'ar': 'الرويبة'},
      position: LatLng(36.7380, 3.2800),
    ),
    Stop(
      id: 'reghaia',
      names: {'en': 'Reghaïa', 'ar': 'رغاية'},
      position: LatLng(36.7370, 3.3400),
    ),
    Stop(
      id: 'boudouaou',
      names: {'en': 'Boudouaou', 'ar': 'بودواو'},
      position: LatLng(36.7290, 3.4110),
    ),
    Stop(
      id: 'boumerdes-centre',
      names: {
        'en': 'Boumerdès centre',
        'fr': 'Boumerdès centre',
        'ar': 'وسط بومرداس',
      },
      position: LatLng(36.7600, 3.4730),
    ),
  ];

  static const _roads = [
    ('grande-poste', 'martyrs'),
    ('grande-poste', 'el-biar'),
    ('grande-poste', 'belouizdad'),
    ('martyrs', 'bab-el-oued'),
    ('bab-el-oued', 'el-biar'),
    ('el-biar', 'ben-aknoun'),
    ('el-biar', 'hydra'),
    ('ben-aknoun', 'hydra'),
    ('hydra', 'bir-mourad-rais'),
    ('bir-mourad-rais', 'kouba'),
    ('belouizdad', 'maqam'),
    ('belouizdad', 'hussein-dey'),
    ('maqam', 'kouba'),
    ('maqam', 'bir-mourad-rais'),
    ('kouba', 'hussein-dey'),
    ('kouba', 'el-harrach'),
    ('hussein-dey', 'kharouba'),
    ('kharouba', 'el-harrach'),
    ('el-harrach', 'bab-ezzouar'),
    ('bab-ezzouar', 'dar-el-beida'),
    ('dar-el-beida', 'airport'),
    ('dar-el-beida', 'rouiba'),
    ('rouiba', 'reghaia'),
    ('reghaia', 'boudouaou'),
    ('boudouaou', 'boumerdes-centre'),
  ];

  static final _byId = {for (final place in places) place.id: place};

  static Stop place(String id) => _byId[id]!;

  static Iterable<String> neighbours(String id) => [
    for (final (a, b) in _roads)
      if (a == id) b else if (b == id) a,
  ];

  static Stop nearest(LatLng position) => places.reduce(
    (a, b) => kmBetween(position, a.position) <= kmBetween(position, b.position)
        ? a
        : b,
  );

  /// The shortest way by road (Dijkstra's algorithm). A pin on the map joins
  /// the roads at the nearest known place.
  static List<LatLng> route(LatLng from, LatLng to) {
    final start = nearest(from).id;
    final end = nearest(to).id;
    final best = {start: 0.0};
    final cameFrom = <String, String>{};
    final open = {start};
    while (open.isNotEmpty) {
      final here = open.reduce((a, b) => best[a]! <= best[b]! ? a : b);
      if (here == end) break;
      open.remove(here);
      for (final next in neighbours(here)) {
        final km =
            best[here]! + kmBetween(place(here).position, place(next).position);
        if (km < (best[next] ?? double.infinity)) {
          best[next] = km;
          cameFrom[next] = here;
          open.add(next);
        }
      }
    }
    final ids = [end];
    while (ids.last != start) {
      ids.add(cameFrom[ids.last]!);
    }
    final road = [for (final id in ids.reversed) place(id).position];
    return [if (from != road.first) from, ...road, if (to != road.last) to];
  }
}
