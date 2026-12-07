import 'package:flutter/widgets.dart';
import 'package:projected/projected.dart';

import '../pack/stadium_pack_lookup.dart';
import '../pack/stadium_slots.dart';
import '../tokens/stadium_tokens.dart';
import 'stadium_live_badge.dart';

/// Responsive tabular sports scoreboard ticker strip built for RIVET and
/// DNA OS broadcast headers.
class StadiumScoreboardStrip extends StatelessWidget {
  final String homeTeam;
  final int homeScore;
  final String awayTeam;
  final int awayScore;
  final String period;
  final String clock;
  final String? downAndDistance;
  final Color? homeColor;
  final Color? awayColor;
  final StadiumLiveStatus? liveStatus;
  final String? semanticLabel;
  final ProjectedThemePack? pack;

  const StadiumScoreboardStrip({
    super.key,
    required this.homeTeam,
    required this.homeScore,
    required this.awayTeam,
    required this.awayScore,
    required this.period,
    required this.clock,
    this.downAndDistance,
    this.homeColor,
    this.awayColor,
    this.liveStatus,
    this.semanticLabel,
    this.pack,
  });

  @override
  Widget build(BuildContext context) {
    final ProjectedThemePack activePack = resolveStadiumPackForSlot(
      context,
      pack: pack,
      requiredSlot: StadiumSlots.scoreboard,
    );
    final StadiumTokens tokens = resolveStadiumTokens(
      context,
      pack: activePack,
    );
    final StadiumPackExtension ext = resolveStadiumExtension(
      context,
      pack: activePack,
    );
    final SurfaceProjection projection = activePack.project<InteractionPhase>(
      StadiumSlots.scoreboard,
      InteractionPhase.idle,
      platformTarget: ProjectedPlatformScope.maybeOf(context),
    );

    final Color effectiveAwayColor = awayColor ?? tokens.secondary;
    final Color effectiveHomeColor = homeColor ?? tokens.primary;
    final Color fg = projection.contentColor ?? tokens.foreground;
    final TextStyle tabularStyle = ext.tabularClockStyle.copyWith(color: fg);

    final String effectiveSemantics =
        semanticLabel ??
        '$awayTeam $awayScore vs $homeTeam $homeScore, $period $clock'
            '${downAndDistance != null ? ', ${downAndDistance!}' : ''}';

    final Widget content = LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        final bool compact = constraints.maxWidth < 480.0;

        final Widget teamsStrip = ExcludeSemantics(
          child: Wrap(
            spacing: 8.0,
            runSpacing: 4.0,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: <Widget>[
              _TeamScoreCell(
                team: awayTeam,
                score: awayScore,
                stripeColor: effectiveAwayColor,
                foreground: fg,
                scoreStyle: tabularStyle.copyWith(fontSize: 16.0),
              ),
              Text(
                '@',
                style: TextStyle(
                  color: tokens.foregroundMuted,
                  fontSize: 12.0,
                  fontWeight: FontWeight.w700,
                ),
              ),
              _TeamScoreCell(
                team: homeTeam,
                score: homeScore,
                stripeColor: effectiveHomeColor,
                foreground: fg,
                scoreStyle: tabularStyle.copyWith(fontSize: 16.0),
              ),
            ],
          ),
        );

        final Widget clockCluster = ExcludeSemantics(
          child: Wrap(
            spacing: 8.0,
            runSpacing: 4.0,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: <Widget>[
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 7.0,
                  vertical: 2.0,
                ),
                decoration: BoxDecoration(
                  color: tokens.surface,
                  borderRadius: BorderRadius.circular(4.0),
                  border: Border.all(color: tokens.borderSubtle),
                ),
                child: Text(
                  period,
                  style: TextStyle(
                    color: tokens.secondary,
                    fontSize: 11.0,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 0.8,
                  ),
                ),
              ),
              Text(clock, style: tabularStyle.copyWith(fontSize: 16.0)),
              if (downAndDistance != null)
                Text(
                  downAndDistance!,
                  style: TextStyle(
                    color: tokens.foregroundMuted,
                    fontSize: 11.0,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.5,
                  ),
                ),
            ],
          ),
        );

        if (compact) {
          return Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              Wrap(
                spacing: 8.0,
                runSpacing: 6.0,
                alignment: WrapAlignment.spaceBetween,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: <Widget>[
                  teamsStrip,
                  if (liveStatus != null)
                    StadiumLiveBadge(status: liveStatus!, pack: activePack),
                ],
              ),
              const SizedBox(height: 8.0),
              clockCluster,
            ],
          );
        }

        return Row(
          children: <Widget>[
            Flexible(child: teamsStrip),
            const SizedBox(width: 14.0),
            Expanded(child: clockCluster),
            if (liveStatus != null) ...<Widget>[
              const SizedBox(width: 10.0),
              StadiumLiveBadge(status: liveStatus!, pack: activePack),
            ],
          ],
        );
      },
    );

    return Semantics(
      container: true,
      explicitChildNodes: true,
      label: effectiveSemantics,
      child: activePack.wrapSurfaceChrome(
        context,
        slot: StadiumSlots.scoreboard,
        projection: projection,
        state: InteractionPhase.idle,
        child: ProjectedSurface.flat(projection: projection, child: content),
      ),
    );
  }
}

class _TeamScoreCell extends StatelessWidget {
  final String team;
  final int score;
  final Color stripeColor;
  final Color foreground;
  final TextStyle scoreStyle;

  const _TeamScoreCell({
    required this.team,
    required this.score,
    required this.stripeColor,
    required this.foreground,
    required this.scoreStyle,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        Container(
          width: 4.0,
          height: 18.0,
          decoration: BoxDecoration(
            color: stripeColor,
            borderRadius: BorderRadius.circular(2.0),
          ),
        ),
        const SizedBox(width: 6.0),
        Text(
          team,
          style: TextStyle(
            color: foreground,
            fontSize: 13.0,
            fontWeight: FontWeight.w800,
            letterSpacing: 0.7,
          ),
        ),
        const SizedBox(width: 8.0),
        Text('$score', style: scoreStyle),
      ],
    );
  }
}
