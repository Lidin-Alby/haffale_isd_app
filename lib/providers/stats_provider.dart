import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:isd_application/services/stats_service.dart';

final statsProvider = Provider<StatsService>((ref) {
  return StatsService();
});
