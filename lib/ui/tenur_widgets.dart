import 'package:flutter/material.dart';
import '../core/contracts/models.dart';
import '../core/format/idr.dart';
import '../theme/tenur_theme.dart';

class RealityCheckHeader extends StatelessWidget {
  const RealityCheckHeader(
      {super.key,
      required this.dailyBurn,
      this.completed = 0,
      this.broken = 0});
  final int dailyBurn, completed, broken;
  @override
  Widget build(BuildContext context) {
    return Container(
        padding: const EdgeInsets.all(16),
        child: Row(children: [
          Expanded(
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                Text('TOTAL DAILY BURN RATE',
                    style: Theme.of(context).textTheme.labelMedium),
                Text('${formatIdr(dailyBurn)}/hari',
                    style: TenurTheme.metric(28))
              ])),
          Text('$completed Tuntas · $broken Putus')
        ]));
  }
}

class DualMarkerProgressBar extends StatelessWidget {
  const DualMarkerProgressBar(
      {super.key,
      required this.progress,
      required this.breakEven,
      required this.targetDays});
  final double progress, breakEven;
  final int targetDays;
  @override
  Widget build(BuildContext context) {
    final reachedBreakEven = progress >= breakEven;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        SizedBox(
          height: 10,
          child: LayoutBuilder(
            builder: (context, constraints) => Stack(
              children: <Widget>[
                Positioned.fill(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(999),
                    child: LinearProgressIndicator(
                      value: progress.clamp(0.0, 1.0),
                      minHeight: 8,
                      backgroundColor: TenurColors.subtle,
                      valueColor: AlwaysStoppedAnimation<Color>(reachedBreakEven
                          ? TenurColors.brass
                          : TenurColors.pine),
                    ),
                  ),
                ),
                if (breakEven > 0 && breakEven < 1)
                  Positioned(
                    left: (constraints.maxWidth * breakEven)
                        .clamp(0.0, constraints.maxWidth - 2),
                    top: 0,
                    bottom: 0,
                    child: Container(width: 2, color: TenurColors.ink),
                  ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 4),
        Text('${formatDays((progress * targetDays).round())} / $targetDays'),
      ],
    );
  }
}

class ItemCard extends StatelessWidget {
  const ItemCard(
      {super.key, required this.item, required this.snapshot, this.onTap});
  final TenurItem item;
  final ValuationSnapshot snapshot;
  final VoidCallback? onTap;
  @override
  Widget build(BuildContext context) {
    return Card(
        child: InkWell(
            onTap: onTap,
            child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(item.name,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: Theme.of(context).textTheme.titleMedium),
                      Text('${formatIdr(snapshot.currentCostPerDay)}/hari',
                          style: TenurTheme.metric(20)),
                      DualMarkerProgressBar(
                          progress: snapshot.daysOwned / item.targetDays,
                          breakEven: snapshot.breakEvenDays / item.targetDays,
                          targetDays: item.targetDays),
                      Text(
                          'Sisa komitmen ${formatIdr(snapshot.remainingCommitmentValue, compact: true)}')
                    ]))));
  }
}

class PresetChips extends StatelessWidget {
  const PresetChips(
      {super.key, required this.presets, this.selected, this.onSelected});
  final List<CategoryPreset> presets;
  final String? selected;
  final ValueChanged<CategoryPreset>? onSelected;
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
            children: presets
                .map<Widget>((p) => Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: ChoiceChip(
                        label: Text(p.label),
                        selected: p.id == selected,
                        onSelected: (_) => onSelected?.call(p))))
                .toList()));
  }
}
