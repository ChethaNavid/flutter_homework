import 'package:flutter_homework/data/repositories/songs/song_repository.dart';
import 'package:flutter_homework/data/repositories/songs/song_repository_remote.dart';
import 'package:flutter_homework/main_common.dart';
import 'package:provider/provider.dart';

List<Provider> get providersLocal {
  return [
    Provider<SongRepository>(create: (context) => SongRepositoryRemote()),
  ];
}

void main() {
  mainCommon(providersLocal);
}
