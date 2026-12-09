import 'package:flutter/material.dart';
import 'package:slidemix/colors.dart';
import 'package:slidemix/extensions/device.dart';
import 'package:slidemix/localizations.dart';
import 'package:slidemix/movies/data/movie.dart';
import 'package:slidemix/movies/movies.dart';
import 'package:slidemix/navigation.dart';
import 'package:slidemix/preview/dialog/preview_actions_dialog.dart';
import 'package:slidemix/preview/dialog/preview_share_dialog.dart';
import 'package:slidemix/preview/widget/preview_player.dart';
import 'package:slidemix/widget/duo_panel.dart';
import 'package:slidemix/widget/toolbar.dart';

class PreviewScreen extends StatefulWidget {
  static Route<void> route(Movie movie) => MaterialPageRoute(
        settings: AppRouteSettings(
          routeName: 'preview',
          screenClass: PreviewScreen,
          arguments: {'id': movie.id},
        ),
        builder: (_) => PreviewScreen._(movie),
      );

  final Movie movie;

  const PreviewScreen._(
    this.movie, {
    Key? key,
  }) : super(key: key);

  @override
  State<PreviewScreen> createState() => _PreviewScreenState();
}

class _PreviewScreenState extends State<PreviewScreen> {
  @override
  Widget build(BuildContext context) {
    final hasDuoPanel = context.hasDuoRightPanel;

    return WillPopScope(
      onWillPop: () async {
        Navigator.of(context).pushAndRemoveUntil(MoviesScreen.route(), (_) => false);
        return false;
      },
      child: DuoPanelScaffold(
        topAction: DuoPanelButton(
          icon: Icons.close,
          label: MaterialLocalizations.of(context).closeButtonLabel,
          iconColor: AppColors.background,
          labelColor: AppColors.background,
          onPressed: () => Navigator.of(context).maybePop(),
        ),
        actions: [
          DuoPanelButton(
            icon: Icons.share_outlined,
            label: AppLocalizations.of(context).previewActionShare,
            iconColor: AppColors.background,
            labelColor: AppColors.background,
            onPressed: () {
              PreviewShareDialog.show(context, widget.movie);
            },
          ),
          DuoPanelButton(
            icon: Icons.delete_forever,
            label: AppLocalizations.of(context).previewActionDelete,
            iconColor: AppColors.border,
            labelColor: AppColors.border,
            onPressed: () => PreviewActionsDialog.deleteMovie(context, widget.movie),
          ),
        ],
        child: Scaffold(
          backgroundColor: AppColors.playerBackground,
          appBar: Toolbar(
            leftIcon: hasDuoPanel
                ? null
                : const Icon(
                    Icons.close,
                    color: AppColors.background,
                  ),
            onLeftIconTapped:
                hasDuoPanel ? null : () => Navigator.of(context).maybePop(),
            rightIcon: hasDuoPanel
                ? null
                : const Icon(
                    Icons.view_headline,
                    color: AppColors.background,
                  ),
            onRightIconTapped: hasDuoPanel
                ? null
                : () async {
                    await PreviewActionsDialog.show(context, movie: widget.movie);
                  },
          ),
          body: SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 16),
              child: PreviewPlayer(widget.movie),
            ),
          ),
        ),
      ),
    );
  }
}
