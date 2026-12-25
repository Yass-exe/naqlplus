import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/formatting.dart';
import '../../core/widgets/fact_row.dart';
import '../../core/widgets/glass_page.dart';
import '../../core/widgets/page_title.dart';
import '../../core/widgets/window_map.dart';
import '../../data/providers.dart';

import '../../data/models/driver_work.dart';
import '../../data/repositories/driver_repository.dart';

/// The other side of a ride: apply, wait for approval, then drive.
class DriveScreen extends ConsumerWidget {
  const DriveScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final work = ref.watch(driverWorkProvider).value ?? const DriverWork();
    return GlassPage(
      children: switch (work.approval) {
        DriverApproval.none => const [_Application()],
        DriverApproval.pending => [
          PageTitle(l10n.drivePending, body: l10n.drivePendingBody),
        ],
        DriverApproval.approved => [
          _Today(work),
          const SizedBox(height: 16),
          if (work.job case final job?) _Job(job, key: ValueKey(job.pin)),
        ],
      },
    );
  }
}

class _Application extends ConsumerStatefulWidget {
  const _Application();

  @override
  ConsumerState<_Application> createState() => _ApplicationState();
}

class _ApplicationState extends ConsumerState<_Application> {
  final _form = GlobalKey<FormState>();
  final _vehicle = TextEditingController();
  final _plate = TextEditingController();

  @override
  void dispose() {
    _vehicle.dispose();
    _plate.dispose();
    super.dispose();
  }

  void _send() {
    if (!_form.currentState!.validate()) return;
    FocusScope.of(context).unfocus();
    ref
        .read(driverRepositoryProvider)
        .apply(
          ref.read(usernameProvider)!,
          vehicle: _vehicle.text.trim(),
          plate: _plate.text.trim(),
        );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final text = Theme.of(context).textTheme;
    String? needed(String? value) =>
        (value ?? '').trim().length < 3 ? l10n.errorRequired : null;
    return Form(
      key: _form,
      child: GlassPanel(
        child: Column(
          children: [
            Text(
              l10n.driveTitle,
              style: text.headlineMedium,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              l10n.driveBody,
              style: text.bodyLarge,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            TextFormField(
              controller: _vehicle,
              validator: needed,
              textInputAction: TextInputAction.next,
              decoration: InputDecoration(labelText: l10n.vanModel),
            ),
            const SizedBox(height: 14),
            TextFormField(
              controller: _plate,
              validator: needed,
              textDirection: TextDirection.ltr,
              onFieldSubmitted: (_) => _send(),
              decoration: InputDecoration(labelText: l10n.plate),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: _send,
                child: Text(l10n.applyDrive, textAlign: TextAlign.center),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Today extends ConsumerWidget {
  const _Today(this.work);

  final DriverWork work;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final text = Theme.of(context).textTheme;
    final isDriving = work.job != null && work.job!.step != JobStep.offered;
    return GlassPanel(
      child: Column(
        children: [
          Text(
            work.isOnline ? l10n.online : l10n.offline,
            style: text.headlineMedium,
            textAlign: TextAlign.center,
          ),
          if (work.job == null) ...[
            const SizedBox(height: 6),
            Text(
              work.isOnline ? l10n.onlineBody : l10n.offlineBody,
              style: text.bodyLarge,
              textAlign: TextAlign.center,
            ),
          ],
          const SizedBox(height: 16),
          FactRow(l10n.earnedToday, l10n.price(work.earned), strong: true),
          FactRow(l10n.segmentRides, '${work.done.length}'),
          if (!isDriving) ...[
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: () => ref
                    .read(driverRepositoryProvider)
                    .setOnline(
                      ref.read(usernameProvider)!,
                      isOnline: !work.isOnline,
                    ),
                child: Text(work.isOnline ? l10n.goOffline : l10n.goOnline),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _Job extends ConsumerStatefulWidget {
  const _Job(this.job, {super.key});

  final DriverJob job;

  @override
  ConsumerState<_Job> createState() => _JobState();
}

class _JobState extends ConsumerState<_Job> {
  final _pin = TextEditingController();
  String? _problem;

  @override
  void dispose() {
    _pin.dispose();
    super.dispose();
  }

  Future<void> _start() async {
    try {
      await ref
          .read(driverRepositoryProvider)
          .start(ref.read(usernameProvider)!, _pin.text.trim());
    } on WrongPin {
      if (mounted) setState(() => _problem = context.l10n.wrongPin);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final text = Theme.of(context).textTheme;
    final job = widget.job;
    final drivers = ref.watch(driverRepositoryProvider);
    final username = ref.watch(usernameProvider);
    if (username == null) return const SizedBox.shrink();
    Widget main(String label, VoidCallback onPressed) => SizedBox(
      width: double.infinity,
      child: FilledButton(
        onPressed: onPressed,
        child: Text(label, textAlign: TextAlign.center),
      ),
    );
    return GlassPanel(
      child: Column(
        children: [
          WindowMap.paths(
            paths: [job.path],
            label: l10n.rideMap,
            height: 180,
            progress: job.step == JobStep.riding ? 0.5 : null,
          ),
          const SizedBox(height: 18),
          Text(
            switch (job.step) {
              JobStep.offered => l10n.newRide,
              JobStep.toPickup => l10n.jobPickup(job.passengerName),
              JobStep.waiting => l10n.jobPin(job.passengerName),
              JobStep.riding => l10n.jobRiding(context.stopName(job.to)),
            },
            style: text.headlineMedium,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 6),
          Text(
            context.routeName(job.from, job.to),
            style: text.titleMedium,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 10),
          FactRow(job.passengerName, '${job.passengerRating} ★'),
          FactRow(l10n.fare, l10n.price(job.price)),
          FactRow(l10n.youEarn, l10n.price(job.earning), strong: true),
          const SizedBox(height: 16),
          ...switch (job.step) {
            JobStep.offered => [
              main(l10n.accept, () => drivers.accept(username)),
              const SizedBox(height: 10),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton(
                  onPressed: () => drivers.decline(username),
                  child: Text(l10n.decline),
                ),
              ),
            ],
            JobStep.toPickup => [
              main(l10n.jobArrived, () => drivers.arrive(username)),
            ],
            JobStep.waiting => [
              Text(
                l10n.jobPinDemo(job.pin),
                style: text.bodyLarge,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _pin,
                textDirection: TextDirection.ltr,
                keyboardType: TextInputType.number,
                onSubmitted: (_) => _start(),
                decoration: InputDecoration(
                  labelText: l10n.rideCode,
                  errorText: _problem,
                  errorMaxLines: 3,
                ),
              ),
              const SizedBox(height: 14),
              main(l10n.jobStart, _start),
            ],
            JobStep.riding => [
              main(l10n.jobFinish, () => drivers.finish(username)),
            ],
          },
        ],
      ),
    );
  }
}
