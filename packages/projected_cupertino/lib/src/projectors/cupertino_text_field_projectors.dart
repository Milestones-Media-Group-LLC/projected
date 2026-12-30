import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:projected/projected.dart';

import '../tokens/cupertino_tokens.dart';

/// Projects a Cupertino text field surface for [tokens] and [state].
SurfaceProjection projectCupertinoTextField(
  CupertinoTokens tokens,
  InteractionPhase state,
) {
  final alpha = state == InteractionPhase.disabled ? 0.5 : 1.0;

  return SurfaceProjection(
    decoration: BoxDecoration(
      color: CupertinoColors.white.withValues(alpha: alpha),
      border: Border.all(
        color: CupertinoColors.systemGrey4.withValues(alpha: alpha),
        width: 0.0, // Hairline border
      ),
      borderRadius: BorderRadius.circular(6.0),
    ),
    textStyle: TextStyle(
      color: tokens.onBackground.withValues(alpha: alpha),
      fontSize: 17.0,
      letterSpacing: -0.41,
      height: 1.29,
    ),
    contentColor: tokens.onBackground.withValues(alpha: alpha),
    padding: const EdgeInsets.symmetric(vertical: 7.0, horizontal: 8.0),
  );
}
