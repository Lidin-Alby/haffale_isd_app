import 'package:flutter_riverpod/legacy.dart';
import 'package:isd_application/features/admin/data/filter.dart';
import 'package:isd_application/services/filter_service.dart';

final filterProvider =
    StateNotifierProvider<FilterServiceNotifier, Set<Filter>>((ref) {
      return FilterServiceNotifier();
    });
