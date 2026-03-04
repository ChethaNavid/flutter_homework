import 'package:flutter/foundation.dart';
import 'package:flutter_homework/data/repositories/songs/song_repository.dart';
import 'package:flutter_homework/model/song.dart';
import 'package:flutter_homework/ui/states/player_state.dart';

class LibraryViewModel extends ChangeNotifier {
  final SongRepository songRepository;
  final PlayerState playerState;

  List<Song> _songs = [];

  LibraryViewModel({required this.songRepository, required this.playerState}) {
    playerState.addListener(_onPlayerStateChanged);
  }

  List<Song> get songs => _songs;
  Song? get currentSong => playerState.currentSong;
  bool get isPlaying => playerState.currentSong != null;

  bool isSongPlaying(Song song) {
    return playerState.currentSong?.id == song.id;
  }

  // Initialize and fetch songs
  Future<void> init() async {
    _songs = songRepository.fetchSongs();
    notifyListeners();
  }

  // User Actions
  void play(Song song) {
    playerState.start(song);
  }

  void stop() {
    playerState.stop();
  }

  void togglePlayPause(Song song) {
    if (isSongPlaying(song)) {
      stop();
    } else {
      play(song);
    }
  }

  // Listen to PlayerState changes
  void _onPlayerStateChanged() {
    notifyListeners();
  }

  @override
  void dispose() {
    playerState.removeListener(_onPlayerStateChanged);
    super.dispose();
  }
}
