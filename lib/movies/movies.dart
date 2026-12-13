// ignore_for_file: library_private_types_in_public_api

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:slidemix/colors.dart';
import 'package:slidemix/creation/creation.dart';
import 'package:slidemix/extensions/device.dart';
import 'package:slidemix/localizations.dart';
import 'package:slidemix/movies/movies_bloc.dart';
import 'package:slidemix/movies/widget/movies_list.dart';
import 'package:slidemix/navigation.dart';
import 'package:slidemix/preview/preview.dart';
import 'package:slidemix/widget/duo_panel.dart';
import 'package:slidemix/widget/toolbar.dart';

class MoviesScreen extends StatefulWidget {
  static Route<void> route() => MaterialPageRoute(
        settings: AppRouteSettings(
          routeName: 'movies',
          screenClass: MoviesScreen,
        ),
        builder: (_) => const MoviesScreen._(),
      );

  const MoviesScreen._({Key? key}) : super(key: key);

  @override
  _MoviesScreenState createState() => _MoviesScreenState();
}

class _MoviesScreenState extends State<MoviesScreen> {
  @override
  Widget build(BuildContext context) {
    final hasDuoPanel = context.hasDuoRightPanel;

    return DuoPanelScaffold(
      actions: [
        DuoPanelButton(
          icon: Icons.add,
          label: AppLocalizations.of(context).newMovie,
          iconColor: AppColors.background,
          labelColor: AppColors.background,
          backgroundColor: AppColors.primary,
          onPressed: () => Navigator.of(context).push(CreationScreen.route()),
        ),
      ],
      child: Scaffold(
        appBar: Toolbar(
          rightIcon: hasDuoPanel
              ? null
              : Image.asset("assets/images/ic_create_movie_small.png"),
          onRightIconTapped: hasDuoPanel
              ? null
              : () => Navigator.of(context).push(CreationScreen.route()),
        ),
        body: SafeArea(
          top: false,
          bottom: false,
          child: BlocBuilder<MoviesBloc, MoviesState>(
            builder: (context, state) {
              return MoviesList(
                state.movies,
                onMovieTap: (movie) {
                  if (movie.isDraft) {
                    Navigator.of(context).push(CreationScreen.route(draftMovie: movie));
                  } else {
                    Navigator.of(context).push(PreviewScreen.route(movie));
                  }
                },
                onToggleFavouriteTap: (movie) {
                  BlocProvider.of<MoviesBloc>(context).toggleFavourite(movie);
                },
                onCreateMovieTap: () {
                  Navigator.of(context).push(CreationScreen.route());
                },
              );
            },
          ),
        ),
      ),
    );
  }
}
