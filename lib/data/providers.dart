import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'repositories/f1_repository.dart';

final f1RepositoryProvider = Provider<F1Repository>((ref) {
  return F1RepositoryImpl();
});
