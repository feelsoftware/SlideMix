// ignore_for_file: library_private_types_in_public_api

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:slidemix/colors.dart';
import 'package:slidemix/creation/creation_bloc.dart';
import 'package:slidemix/creation/dialog/creation_settings_dialog.dart';
import 'package:slidemix/creation/dialog/pick_media_dialog.dart';
import 'package:slidemix/creation/dialog/creation_cancel_dialog.dart';
import 'package:slidemix/creation/dialog/creation_leave_dialog.dart';
import 'package:slidemix/creation/widget/creation_list.dart';
import 'package:slidemix/creation/widget/creation_loading.dart';
import 'package:slidemix/creator/slideshow_creator.dart';
import 'package:slidemix/extensions/device.dart';
import 'package:slidemix/localizations.dart';
import 'package:slidemix/logger.dart';
import 'package:slidemix/movies/data/movie.dart';
import 'package:slidemix/navigation.dart';
import 'package:slidemix/preview/preview.dart';
import 'package:slidemix/widget/button.dart';
import 'package:slidemix/widget/duo_panel.dart';
import 'package:slidemix/widget/toolbar.dart';

class CreationScreen extends StatefulWidget {
  static Route<void> route({
    Movie? draftMovie,
  }) =>
      MaterialPageRoute(
        settings: AppRouteSettings(
          routeName: 'creation',
          screenClass: CreationScreen,
        ),
        builder: (_) => CreationScreen._(draftMovie: draftMovie),
      );

  final Movie? draftMovie;

  const CreationScreen._({
    Key? key,
    this.draftMovie,
  }) : super(key: key);

  @override
  _CreationScreenState createState() => _CreationScreenState();
}

class _CreationScreenState extends State<CreationScreen> {
  bool _openFilesPicker = true;
  bool _openSettingsAfterMedia = true;

  @override
  void initState() {
    super.initState();

    _openFilesPicker = widget.draftMovie == null;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_openFilesPicker) {
        _openFilesPicker = false;
        _pickMedia();
      }
      if (widget.draftMovie != null) {
        BlocProvider.of<CreationBloc>(context).openDraft(widget.draftMovie!);
      }
    });
  }

  void _pickMedia() async {
    final files = await PickMediaDialog.show(context);
    if (!mounted || files.isEmpty) return;
    BlocProvider.of<CreationBloc>(context).pickFiles(files);

    if (_openSettingsAfterMedia) {
      _openSettingsAfterMedia = false;
      _openSettings();
    }
  }

  void _openSettings() {
    CreationSettingsDialog.show(context);
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        if (BlocProvider.of<CreationBloc>(context).state.isLoading) {
          final cancelCreationResult = await CancelCreationDialog.show(context);
          if (!mounted) return false;

          switch (cancelCreationResult) {
            case CancelCreationResult.dismiss:
              // Keep current screen
              return false;

            case CancelCreationResult.cancel:
              await BlocProvider.of<CreationBloc>(context).cancelCreation();
              // Keep current screen
              return false;
          }
        }

        if (!mounted) return false;

        LeaveCreationResult? leaveCreationResult;
        if (BlocProvider.of<CreationBloc>(context).state.media.isNotEmpty) {
          // Ask if user wants to leave
          final result = await LeaveCreationDialog.show(context);
          if (result == null) {
            // Dismissed
            return false;
          }
          leaveCreationResult = result;
        } else {
          leaveCreationResult = LeaveCreationResult.leave;
        }
        if (!mounted) return false;

        final route = await BlocProvider.of<CreationBloc>(context).reset(
          deleteDraft: leaveCreationResult == LeaveCreationResult.leave,
        );
        if (!mounted) return false;
        Navigator.of(context).pushAndRemoveUntil(route, (_) => false);
        return false;
      },
      child: BlocBuilder<CreationBloc, CreationState>(
        builder: (context, state) {
          final hasDuoPanel = context.hasDuoRightPanel;

          return DuoPanelScaffold(
            topAction: DuoPanelButton(
              icon: Icons.close,
              label: MaterialLocalizations.of(context).closeButtonLabel,
              onPressed: () => Navigator.of(context).maybePop(),
            ),
            actions: [
              DuoPanelButton(
                icon: Icons.add_photo_alternate_outlined,
                label: AppLocalizations.of(context).pickMediaDialogTitle,
                onPressed: () => _pickMedia(),
              ),
              DuoPanelButton(
                icon: Icons.settings,
                label: AppLocalizations.of(context).changeCreationSettingsDialogTitle,
                onPressed: () => _openSettings(),
              ),
              DuoPanelButton(
                icon: Icons.movie_creation_outlined,
                label: AppLocalizations.of(context).createMovie,
                iconColor: AppColors.background,
                labelColor: AppColors.background,
                backgroundColor:
                    state.isCreationAllowed ? AppColors.primary : Colors.transparent,
                isEnabled: state.isCreationAllowed,
                onPressed: _createMovie,
                onPressedButDisabled: () => _onCreateMovieDisabled(state),
              ),
            ],
            child: Scaffold(
              appBar: Toolbar(
                leftIcon: hasDuoPanel ? null : const Icon(Icons.close),
                onLeftIconTapped:
                    hasDuoPanel ? null : () => Navigator.of(context).maybePop(),
                rightIcon: hasDuoPanel ? null : const Icon(Icons.settings),
                onRightIconTapped: hasDuoPanel ? null : () => _openSettings(),
              ),
              body: Stack(
                children: <Widget>[
                  SafeArea(
                    top: false,
                    bottom: false,
                    child: Stack(
                      children: <Widget>[
                        CreationList(
                          state.media,
                          onAddMedia: () => _pickMedia(),
                          onDeleteMedia: (media) {
                            BlocProvider.of<CreationBloc>(context).deleteMedia(media);
                          },
                        ),
                        if (!hasDuoPanel)
                          Padding(
                            padding: EdgeInsets.only(
                              bottom: 32 + MediaQuery.paddingOf(context).bottom,
                            ),
                            child: Align(
                              alignment: Alignment.bottomCenter,
                              child: FractionallySizedBox(
                                widthFactor: 0.5,
                                child: PrimaryButton(
                                  AppLocalizations.of(context).createMovie,
                                  onPressed: _createMovie,
                                  isEnabled: state.isCreationAllowed,
                                  onPressedButDisabled: () =>
                                      _onCreateMovieDisabled(state),
                                  backgroundColor: AppColors.background,
                                ),
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                  if (state.isLoading)
                    CreationLoading(
                      loadingProgress: state.loadingProgress,
                      isInfiniteLoading: state.isInfiniteLoading,
                    ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Future<void> _createMovie() async {
    Movie movie;
    try {
      movie = await BlocProvider.of<CreationBloc>(context).createMovie();
    } on CancellationException {
      return;
    } catch (ex) {
      if (!mounted) return;
      final snackBar = SnackBar(
        content: Text(ex.toString()),
        backgroundColor: AppColors.error,
      );
      ScaffoldMessenger.of(context).showSnackBar(snackBar);
      return;
    } finally {
      if (mounted) CancelCreationDialog.dismiss(context);
    }

    if (!mounted) return;
    Navigator.of(context).pushAndRemoveUntil(
      PreviewScreen.route(movie),
      (_) => false,
    );
  }

  void _onCreateMovieDisabled(CreationState state) {
    Logger.d('"create" pressed, but not enough media');
    final snackBar = SnackBar(
      content: Text(
        AppLocalizations.of(context).notEnoughMediaToCreateMovie(
          state.minMediaCountToProceed,
        ),
      ),
    );
    ScaffoldMessenger.of(context).showSnackBar(snackBar);
  }
}
