import 'package:flutter/material.dart';

import '../logic/shells.dart';
import '../models/profile.dart';
import '../theme/app_theme.dart';
import '../theme/colors.dart';

class ShellSheet extends StatefulWidget {
  final Profile profile;
  final bool revealsMe;
  const ShellSheet({super.key, required this.profile, this.revealsMe = false});

  @override
  State<ShellSheet> createState() => _ShellSheetState();
}

class _ShellSheetState extends State<ShellSheet> {
  OpenerId openerId = OpenerId.trip;
  String? activity;

  @override
  Widget build(BuildContext context) {
    final p = widget.profile;
    final ctx = OpenerContext(
      name: p.name,
      city: p.trip.city,
      itemLabel: '${p.trip.city} trip',
      activity: activity,
    );
    final ready = isOpenerReady(openerId, activity);
    final opener = openerById(openerId);

    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.xl,
        0,
        AppSpacing.xl,
        AppSpacing.xxl,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Send ${p.name} a shell 🐚', style: AppText.pageTitle),
          const SizedBox(height: AppSpacing.lg),

          Wrap(
            spacing: AppSpacing.sm,
            runSpacing: AppSpacing.sm,
            children: openers
                .map(
                  (o) => ChoiceChip(
                    label: Text(o.label),
                    selected: o.id == openerId,
                    onSelected: (_) => setState(() {
                      openerId = o.id;
                      activity = null;
                    }),
                  ),
                )
                .toList(),
          ),

          if (opener.needsActivity) ...[
            const SizedBox(height: AppSpacing.lg),
            const Text('Pick an activity', style: AppText.title),
            const SizedBox(height: AppSpacing.sm),
            Wrap(
              spacing: AppSpacing.sm,
              runSpacing: AppSpacing.sm,
              children: p.trip.activities
                  .map(
                    (a) => ChoiceChip(
                      label: Text(a),
                      selected: a == activity,
                      onSelected: (_) => setState(() => activity = a),
                    ),
                  )
                  .toList(),
            ),
          ],

          const SizedBox(height: AppSpacing.xl),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(AppSpacing.lg),
            decoration: BoxDecoration(
              color: mist,
              borderRadius: BorderRadius.circular(AppRadius.sm),
            ),
            child: Text(
              ready
                  ? buildFirstMessage(openerId, ctx)
                  : 'Pick an activity to see your message',
              style: AppText.body.copyWith(
                fontStyle: ready ? FontStyle.normal : FontStyle.italic,
              ),
            ),
          ),

          if (widget.revealsMe) ...[
            const SizedBox(height: AppSpacing.md),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(Icons.visibility_outlined, size: 16, color: forest),
                const SizedBox(width: AppSpacing.sm),
                Expanded(
                  child: Text(
                    'Your profile is only visible to women. Sending this shell lets ${p.name} see your profile.',
                    style: AppText.bodySmall,
                  ),
                ),
              ],
            ),
          ],

          const SizedBox(height: AppSpacing.xl),
          SizedBox(
            width: double.infinity,
            child: FilledButton(
              onPressed: ready
                  ? () => Navigator.pop(
                      context,
                      SentShell(
                        toId: p.id,
                        message: buildFirstMessage(openerId, ctx),
                      ),
                    )
                  : null,
              child: const Text('Send shell'),
            ),
          ),
        ],
      ),
    );
  }
}
