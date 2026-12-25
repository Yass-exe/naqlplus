import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/formatting.dart';
import '../../core/widgets/forward_icon.dart';
import '../../core/widgets/glass.dart';
import '../../core/widgets/glass_page.dart';
import '../../core/widgets/page_title.dart';
import '../../data/providers.dart';

import '../../data/models/notice.dart';
import '../rides/ride_words.dart';

/// The inbox. Opening it marks everything as read; what was new keeps its
/// dot until the page closes.
class NoticesScreen extends ConsumerStatefulWidget {
  const NoticesScreen({super.key});

  @override
  ConsumerState<NoticesScreen> createState() => _NoticesScreenState();
}

class _NoticesScreenState extends ConsumerState<NoticesScreen> {
  late final int _new = ref.read(unreadProvider);

  @override
  void initState() {
    super.initState();
    // Read before the first frame, and changed only after it.
    _new;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) ref.read(noticesProvider.notifier).readAll();
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final notices = ref.watch(noticesProvider);
    return GlassPage(
      children: [
        PageTitle(
          l10n.notices,
          body: notices.isEmpty ? l10n.noticesEmpty : null,
        ),
        const SizedBox(height: 20),
        if (notices.isNotEmpty)
          Glass(
            radius: 36,
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 14),
              child: Column(
                children: [
                  for (final (index, notice) in notices.indexed)
                    _NoticeRow(notice, isNew: index < _new),
                ],
              ),
            ),
          ),
      ],
    );
  }
}

class _NoticeRow extends StatelessWidget {
  const _NoticeRow(this.notice, {required this.isNew});

  final Notice notice;
  final bool isNew;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final text = Theme.of(context).textTheme;
    final place = notice.place == null ? '' : context.stopName(notice.place!);
    final detail = notice.detail;
    final (icon, words) = switch (notice.kind) {
      NoticeKind.driverFound => (
        LucideIcons.van,
        l10n.noticeDriverFound(detail),
      ),
      NoticeKind.driverArrived => (
        LucideIcons.mapPin,
        l10n.noticeArrived(detail),
      ),
      NoticeKind.rideDone => (LucideIcons.star, l10n.noticeRideDone(place)),
      NoticeKind.rideCanceled => (
        LucideIcons.circleX,
        l10n.noticeRideCanceled(place),
      ),
      NoticeKind.busBooked => (
        LucideIcons.bus,
        l10n.noticeBooked(place, detail),
      ),
      NoticeKind.busCanceled => (
        LucideIcons.circleX,
        l10n.noticeBusCanceled(place),
      ),
      NoticeKind.groupOffer => (
        LucideIcons.users,
        l10n.noticeOffer(detail, place),
      ),
      NoticeKind.groupAccepted => (
        LucideIcons.circleCheck,
        l10n.noticeAccepted(place, detail),
      ),
      NoticeKind.driverApproved => (
        LucideIcons.badgeCheck,
        l10n.noticeApproved,
      ),
      NoticeKind.helpSent => (LucideIcons.lifeBuoy, l10n.noticeHelp(detail)),
    };
    return InkWell(
      onTap: () => context.push(notice.path),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        child: Row(
          children: [
            Badge(isLabelVisible: isNew, child: Icon(icon, size: 22)),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(words, style: text.titleMedium),
                  Text(context.formatMoment(notice.at), style: text.bodyMedium),
                ],
              ),
            ),
            const ForwardIcon(),
          ],
        ),
      ),
    );
  }
}
