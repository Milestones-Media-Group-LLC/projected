import 'package:flutter/widgets.dart';

import '../tokens/stadium_tokens.dart';

const Duration kStadiumDuration = Duration(milliseconds: 110);
const Curve kStadiumCurve = Curves.easeOutCubic;

Color stadiumBlend(Color base, Color overlay, double t) =>
    Color.lerp(base, overlay, t)!;

Color stadiumDisabledBg(StadiumTokens tokens) =>
    tokens.surfaceElevated.withAlpha(115);

Color stadiumDisabledFg(StadiumTokens tokens) =>
    tokens.foregroundMuted.withAlpha(110);

Color stadiumDisabledBorder(StadiumTokens tokens) =>
    tokens.borderSubtle.withAlpha(115);
