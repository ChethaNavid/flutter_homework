import 'package:flutter/material.dart';
import 'package:flutter_homework/model/song.dart';
import 'package:flutter_homework/ui/screens/library/view_model/library_view_model.dart';
import 'package:flutter_homework/ui/states/settings_state.dart';
import 'package:flutter_homework/ui/theme/theme.dart';
import 'package:provider/provider.dart';

class LibraryContent extends StatelessWidget {
  const LibraryContent({super.key});

  @override
  Widget build(BuildContext context) {
    // Watch the library view model
    LibraryViewModel viewModel = context.watch<LibraryViewModel>();

    // Watch the app settings state for theme
    AppSettingsState settingsState = context.watch<AppSettingsState>();

    return Scaffold(
      backgroundColor: settingsState.theme.backgroundColor,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox(height: 16),
          Text("Library", style: AppTextStyles.heading),

          SizedBox(height: 50),

          Expanded(
            child: ListView.builder(
              itemCount: viewModel.songs.length,
              itemBuilder: (context, index) => SongTile(
                song: viewModel.songs[index],
                isPlaying: viewModel.isSongPlaying(viewModel.songs[index]),
                onTap: () {
                  viewModel.play(viewModel.songs[index]);
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class SongTile extends StatelessWidget {
  const SongTile({
    super.key,
    required this.song,
    required this.isPlaying,
    required this.onTap,
  });

  final Song song;
  final bool isPlaying;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: onTap,
      title: Text(song.title),
      trailing: Text(
        isPlaying ? "Playing" : "",
        style: TextStyle(color: Colors.amber),
      ),
    );
  }
}
