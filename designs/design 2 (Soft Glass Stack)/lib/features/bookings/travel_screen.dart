import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/formatting.dart';
import '../../core/widgets/busy_button.dart';
import '../../core/widgets/glass_page.dart';
import '../../core/widgets/window_map.dart';
import '../../data/models/booking.dart';
import '../../data/providers.dart';

/// The day of the trip: board, ride, arrive. Version 1 has no live position,
/// so a demo button moves from one step to the next.
class TravelScreen extends ConsumerStatefulWidget {
  const TravelScreen({required this.code, super.key});

  final String code;

  @override
  ConsumerState<TravelScreen> createState() => _TravelScreenState();
}

class _TravelScreenState extends ConsumerState<TravelScreen> {
  static const _lastStep = 2;
  var _step = 0;
  var _isBusy = false;

  Future<void> _finish() async {
    setState(() => _isBusy = true);
    try {
      await ref.read(bookingsProvider.notifier).complete(widget.code);
      if (mounted) context.go('/');
    } on Exception {
      if (mounted) context.showMessage(context.l10n.errorGeneral);
    } finally {
      if (mounted) setState(() => _isBusy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final text = Theme.of(context).textTheme;
    final Booking? booking = ref.watch(bookingProvider(widget.code)).value;
    if (booking == null) {
      return GlassPage(
        children: [
          GlassPanel(
            child: Text(l10n.bookingNotFound, textAlign: TextAlign.center),
          ),
        ],
      );
    }
    final trip = booking.trip;
    final (title, body) = switch (_step) {
      0 => (
        l10n.stageBoarding,
        l10n.stageBoardingBody(
          context.vehicleName(trip).toLowerCase(),
          context.stopName(trip.from),
          context.formatTime(trip.departure),
        ),
      ),
      1 => (
        l10n.stageOnWay,
        l10n.stageOnWayBody(
          context.stopName(trip.to),
          context.formatTime(trip.arrival),
        ),
      ),
      _ => (
        l10n.stageArrived,
        l10n.stageArrivedBody(context.stopName(trip.to)),
      ),
    };
    return GlassPage(
      children: [
        GlassPanel(
          child: Column(
            children: [
              TweenAnimationBuilder<double>(
                tween: Tween(end: _step / _lastStep),
                duration: MediaQuery.disableAnimationsOf(context)
                    ? Duration.zero
                    : const Duration(milliseconds: 1400),
                curve: Curves.easeInOut,
                builder: (context, progress, _) =>
                    WindowMap(trip: trip, height: 220, progress: progress),
              ),
              const SizedBox(height: 24),
              _Steps(
                current: _step,
                labels: [l10n.stepBoard, l10n.stepRide, l10n.stepArrive],
              ),
              const SizedBox(height: 24),
              Semantics(
                liveRegion: true,
                child: Column(
                  children: [
                    Text(
                      title,
                      style: text.headlineMedium,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      body,
                      style: text.bodyLarge,
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
              if (_step == 0) ...[
                const SizedBox(height: 22),
                Text(booking.code, style: text.displaySmall),
                Text(
                  l10n.showCode,
                  style: text.bodyLarge,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 14),
                Text(
                  '${l10n.placeCount(booking.places)}${context.comma}'
                  '${l10n.payDriver(booking.total)}',
                  style: text.titleMedium,
                  textAlign: TextAlign.center,
                ),
              ],
              const SizedBox(height: 26),
              SizedBox(
                width: double.infinity,
                child: BusyButton(
                  label: _step < _lastStep ? l10n.demoNext : l10n.finishTrip,
                  isBusy: _isBusy,
                  onPressed: _step < _lastStep
                      ? () => setState(() => _step++)
                      : _finish,
                ),
              ),
              const SizedBox(height: 14),
              Text(
                l10n.demoNote,
                style: text.bodyMedium,
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _Steps extends StatelessWidget {
  const _Steps({required this.current, required this.labels});

  final int current;
  final List<String> labels;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (final (index, label) in labels.indexed)
          Expanded(
            child: Semantics(
              selected: index == current,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 3),
                child: Column(
                  children: [
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 280),
                      height: 6,
                      decoration: BoxDecoration(
                        color: index <= current
                            ? colors.primary
                            : colors.outlineVariant,
                        borderRadius: BorderRadius.circular(3),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      label,
                      textAlign: TextAlign.center,
                      style: text.bodyMedium?.copyWith(
                        fontWeight: index == current ? FontWeight.w600 : null,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
      ],
    );
  }
}
