import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/formatting.dart';
import '../../core/widgets/busy_button.dart';
import '../../core/widgets/glass_page.dart';
import '../../core/widgets/stop_field.dart';
import '../../data/providers.dart';

import '../../data/models/stop.dart';
import '../search/stop_picker.dart';

/// What operators need to give a price.
class NewGroupScreen extends ConsumerStatefulWidget {
  const NewGroupScreen({super.key});

  @override
  ConsumerState<NewGroupScreen> createState() => _NewGroupScreenState();
}

class _NewGroupScreenState extends ConsumerState<NewGroupScreen> {
  static const _fewest = 5;
  static const _most = 50;

  /// Leaves room for the offers and the 48 hours to cancel.
  static const _firstDay = 3;

  Stop? _from;
  Stop? _to;
  late DateTime _departure;
  var _people = 15;
  var _isBusy = false;

  @override
  void initState() {
    super.initState();
    final now = ref.read(clockProvider)();
    _departure = DateTime(now.year, now.month, now.day + 7, 8);
  }

  Future<void> _pickDay() async {
    final now = ref.read(clockProvider)();
    final day = await showDatePicker(
      context: context,
      initialDate: _departure,
      firstDate: DateTime(now.year, now.month, now.day + _firstDay),
      lastDate: DateTime(now.year, now.month, now.day + 90),
    );
    if (day == null) return;
    setState(
      () => _departure = DateTime(
        day.year,
        day.month,
        day.day,
        _departure.hour,
        _departure.minute,
      ),
    );
  }

  Future<void> _pickTime() async {
    final time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(_departure),
    );
    if (time == null) return;
    setState(
      () => _departure = DateTime(
        _departure.year,
        _departure.month,
        _departure.day,
        time.hour,
        time.minute,
      ),
    );
  }

  Future<void> _send() async {
    final l10n = context.l10n;
    if (_from!.id == _to!.id) {
      context.showMessage(l10n.samePlace);
      return;
    }
    setState(() => _isBusy = true);
    try {
      final request = await ref
          .read(groupRepositoryProvider)
          .send(
            ref.read(usernameProvider)!,
            from: _from!,
            to: _to!,
            departure: _departure,
            passengers: _people,
          );
      if (mounted) context.go('/groups/${request.id}');
    } on Exception {
      if (mounted) context.showMessage(l10n.errorGeneral);
    } finally {
      if (mounted) setState(() => _isBusy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final text = Theme.of(context).textTheme;
    Widget stop(
      String label,
      IconData icon,
      Stop? value,
      void Function(Stop) use,
    ) => StopField(
      label: label,
      icon: icon,
      value: value == null ? l10n.chooseDestination : context.stopName(value),
      onTap: () async {
        final chosen = await pickStop(context, title: label);
        if (chosen != null) setState(() => use(chosen));
      },
    );
    return GlassPage(
      children: [
        GlassPanel(
          child: Column(
            children: [
              Text(
                l10n.groupNew,
                style: text.headlineMedium,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 20),
              stop(
                l10n.pickup,
                LucideIcons.circle,
                _from,
                (value) => _from = value,
              ),
              const SizedBox(height: 10),
              stop(
                l10n.destination,
                LucideIcons.mapPin,
                _to,
                (value) => _to = value,
              ),
              const SizedBox(height: 10),
              StopField(
                label: l10n.pickDate,
                icon: LucideIcons.calendar,
                value: context.formatDay(_departure),
                onTap: _pickDay,
              ),
              const SizedBox(height: 10),
              StopField(
                label: l10n.pickTime,
                icon: LucideIcons.clock,
                value: context.formatTime(_departure),
                onTap: _pickTime,
              ),
              const SizedBox(height: 18),
              Text(l10n.people, style: text.titleMedium),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  IconButton.filledTonal(
                    onPressed: _people <= _fewest
                        ? null
                        : () => setState(() => _people--),
                    tooltip: l10n.fewerPeople,
                    icon: const Icon(LucideIcons.minus),
                  ),
                  SizedBox(
                    width: 92,
                    child: Text(
                      '$_people',
                      style: text.displaySmall,
                      textAlign: TextAlign.center,
                    ),
                  ),
                  IconButton.filledTonal(
                    onPressed: _people >= _most
                        ? null
                        : () => setState(() => _people++),
                    tooltip: l10n.morePeople,
                    icon: const Icon(LucideIcons.plus),
                  ),
                ],
              ),
              Slider(
                value: _people.toDouble(),
                min: _fewest.toDouble(),
                max: _most.toDouble(),
                divisions: _most - _fewest,
                label: '$_people',
                semanticFormatterCallback: (value) =>
                    l10n.peopleCount(value.round()),
                onChanged: (value) => setState(() => _people = value.round()),
              ),
              const SizedBox(height: 14),
              SizedBox(
                width: double.infinity,
                child: BusyButton(
                  label: l10n.groupSend,
                  isBusy: _isBusy,
                  onPressed: _from == null || _to == null ? null : _send,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
