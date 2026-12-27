import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:share_plus/share_plus.dart';

import '../application/tenur_app_service.dart';
import '../core/contracts/models.dart';
import '../core/format/idr.dart';
import '../domain/category_presets.dart';
import '../platform/milestone_scheduler.dart';
import '../platform/widget_snapshot_sync.dart';
import '../theme/tenur_theme.dart';
import 'tenur_widgets.dart';

class TenurAppView extends StatefulWidget {
  const TenurAppView({super.key, required this.service});
  final TenurAppService service;

  @override
  State<TenurAppView> createState() => _TenurAppViewState();
}

class _TenurAppViewState extends State<TenurAppView> {
  int _tab = 0;
  bool _loading = true;
  List<TenurItem> _items = <TenurItem>[];
  final Map<String, ValuationSnapshot> _snapshots =
      <String, ValuationSnapshot>{};
  final WidgetSnapshotSync _widgetSync = WidgetSnapshotSync();
  final MilestoneScheduler _milestoneScheduler = MilestoneScheduler();

  @override
  void initState() {
    super.initState();
    _reload();
  }

  Future<void> _reload() async {
    final items = await widget.service.repository.listItems();
    final snapshots = <String, ValuationSnapshot>{};
    for (final item in items) {
      snapshots[item.id] = await widget.service.valuation(item.id);
      if (item.status == ItemStatus.active ||
          item.status == ItemStatus.simulating) {
        await _milestoneScheduler.scheduleForItem(
          itemId: item.id,
          start: item.purchaseDate ?? DateTime.now(),
          targetDays: item.targetDays,
          breakEvenDays: snapshots[item.id]!.breakEvenDays,
          coolingOffUntil: item.coolingOffUntil,
        );
      }
    }
    if (items.isNotEmpty) {
      final pinned = items.firstWhere(
        (item) => item.status == ItemStatus.active,
        orElse: () => items.first,
      );
      final pinnedSnapshot = snapshots[pinned.id];
      if (pinnedSnapshot != null) {
        await _widgetSync.sync(
          pinned.name,
          '${formatIdr(pinnedSnapshot.currentCostPerDay)}/hari',
        );
      }
    }
    if (!mounted) return;
    setState(() {
      _items = items;
      _snapshots
        ..clear()
        ..addAll(snapshots);
      _loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final titles = <String>['Portofolio', 'Simulasi', 'Riwayat'];
    return Scaffold(
      appBar: AppBar(
        title: Text(titles[_tab]),
        actions: <Widget>[
          IconButton(
            tooltip: 'Pengaturan & Backup',
            icon: const Icon(Icons.settings_outlined),
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (_) =>
                    _SettingsPage(service: widget.service, onChanged: _reload),
              ),
            ),
          ),
        ],
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : IndexedStack(
              index: _tab,
              children: <Widget>[_portfolio(), _simulation(), _history()],
            ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _tab,
        onTap: (value) => setState(() => _tab = value),
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
              icon: Icon(Icons.inventory_2_outlined), label: 'Portofolio'),
          BottomNavigationBarItem(
              icon: Icon(Icons.query_stats), label: 'Simulasi'),
          BottomNavigationBarItem(icon: Icon(Icons.history), label: 'Riwayat'),
        ],
      ),
      floatingActionButton: _tab < 2
          ? FloatingActionButton.extended(
              onPressed: () async {
                await Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => _AddItemPage(
                      service: widget.service,
                      simulation: _tab == 1,
                    ),
                  ),
                );
                _reload();
              },
              icon: const Icon(Icons.add),
              label: Text(_tab == 0 ? 'Tambah Barang' : 'Simulasi Baru'),
            )
          : null,
    );
  }

  Widget _portfolio() {
    final active =
        _items.where((item) => item.status == ItemStatus.active).toList();
    final burn = active.fold<double>(0,
        (total, item) => total + (_snapshots[item.id]?.currentCostPerDay ?? 0));
    final completed = _items
        .where((item) => item.status == ItemStatus.retiredCompleted)
        .length;
    final broken = _items
        .where((item) => item.status == ItemStatus.retiredBrokenUpgrade)
        .length;
    return ListView(
      padding: const EdgeInsets.all(16),
      children: <Widget>[
        RealityCheckHeader(
            dailyBurn: burn.round(), completed: completed, broken: broken),
        const SizedBox(height: 12),
        if (active.isEmpty)
          _EmptyState(onAdd: () => setState(() => _tab = 0))
        else
          ...active.map(
            (item) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: ItemCard(
                item: item,
                snapshot: _snapshots[item.id]!,
                onTap: () => _openDetail(item),
              ),
            ),
          ),
      ],
    );
  }

  Widget _simulation() {
    final simulations =
        _items.where((item) => item.status == ItemStatus.simulating).toList();
    final activeBurn =
        _items.where((item) => item.status == ItemStatus.active).fold<double>(
              0,
              (total, item) =>
                  total + (_snapshots[item.id]?.currentCostPerDay ?? 0),
            );
    return ListView(
      padding: const EdgeInsets.all(16),
      children: <Widget>[
        Card(
          color: TenurColors.terracottaSoft,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child:
                Text('Burn rate aktif: ${formatIdr(activeBurn.round())}/hari'),
          ),
        ),
        const SizedBox(height: 12),
        if (simulations.isEmpty)
          const _EmptyStateText(
              text:
                  'Belum ada simulasi. Gunakan jeda sebelum membeli barang baru.')
        else
          ...simulations.map((item) => _SimulationCard(
              item: item,
              snapshot: _snapshots[item.id]!,
              onActivate: () async {
                await widget.service.convertSimulation(item.id);
                await _reload();
              },
              onDelete: () async {
                await widget.service.repository.deleteItem(item.id);
                await _reload();
              })),
      ],
    );
  }

  Widget _history() {
    final archived = _items
        .where((item) =>
            item.status != ItemStatus.active &&
            item.status != ItemStatus.simulating)
        .toList();
    final completed = archived
        .where((item) => item.status == ItemStatus.retiredCompleted)
        .length;
    final broken = archived
        .where((item) => item.status == ItemStatus.retiredBrokenUpgrade)
        .length;
    final force = archived
        .where((item) => item.status == ItemStatus.retiredForceMajeure)
        .length;
    return ListView(
      padding: const EdgeInsets.all(16),
      children: <Widget>[
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: <Widget>[
                  _Score(
                      label: 'Tuntas',
                      value: '$completed',
                      color: TenurColors.brass),
                  _Score(
                      label: 'Ganti/Bosan',
                      value: '$broken',
                      color: TenurColors.terracotta),
                  _Score(
                      label: 'Rusak/Hilang',
                      value: '$force',
                      color: TenurColors.slate),
                ]),
          ),
        ),
        const SizedBox(height: 12),
        if (archived.isEmpty)
          const _EmptyStateText(text: 'Belum ada barang di riwayat.')
        else
          ...archived.map(
            (item) => Card(
              child: ListTile(
                title: Text(item.name,
                    maxLines: 1, overflow: TextOverflow.ellipsis),
                subtitle: Text(_statusLabel(item.status)),
                trailing: Text(formatIdr(
                    _snapshots[item.id]?.realizedNetCost ?? item.purchasePrice,
                    compact: true)),
                onTap: () => _openDetail(item),
              ),
            ),
          ),
      ],
    );
  }

  void _openDetail(TenurItem item) {
    Navigator.of(context).push(MaterialPageRoute<void>(
        builder: (_) => _DetailPage(
            service: widget.service,
            item: item,
            snapshot: _snapshots[item.id]!,
            onChanged: _reload)));
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState({required this.onAdd});
  final VoidCallback onAdd;
  @override
  Widget build(BuildContext context) => Card(
      child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(children: <Widget>[
            const Icon(Icons.inventory_2_outlined, size: 36),
            const SizedBox(height: 12),
            const Text(
                'Belum ada barang aktif. Catat satu barang mahal yang ingin kamu pakai sampai tuntas.',
                textAlign: TextAlign.center),
            const SizedBox(height: 12),
            ElevatedButton(onPressed: onAdd, child: const Text('Tambah Barang'))
          ])));
}

class _EmptyStateText extends StatelessWidget {
  const _EmptyStateText({required this.text});
  final String text;
  @override
  Widget build(BuildContext context) => Card(
      child: Padding(
          padding: const EdgeInsets.all(24),
          child: Text(text, textAlign: TextAlign.center)));
}

class _Score extends StatelessWidget {
  const _Score({required this.label, required this.value, required this.color});
  final String label;
  final String value;
  final Color color;
  @override
  Widget build(BuildContext context) => Column(children: <Widget>[
        Text(value, style: TenurTheme.metric(24, color: color)),
        Text(label, style: Theme.of(context).textTheme.labelMedium)
      ]);
}

class _SimulationCard extends StatelessWidget {
  const _SimulationCard(
      {required this.item,
      required this.snapshot,
      required this.onActivate,
      required this.onDelete});
  final TenurItem item;
  final ValuationSnapshot snapshot;
  final VoidCallback onActivate;
  final VoidCallback onDelete;
  @override
  Widget build(BuildContext context) => Card(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(item.name, style: Theme.of(context).textTheme.titleMedium),
              Text('${formatIdr(snapshot.currentCostPerDay)}/hari jika aktif',
                  style: TenurTheme.metric(20)),
              const SizedBox(height: 8),
              Text('Estimasi impas setelah ${snapshot.breakEvenDays} hari'),
              Row(
                children: <Widget>[
                  Expanded(
                      child: ElevatedButton(
                          onPressed: onActivate,
                          child: const Text('Jadi Beli → Aktifkan'))),
                  IconButton(
                      onPressed: onDelete,
                      tooltip: 'Hapus simulasi',
                      icon: const Icon(Icons.delete_outline)),
                ],
              ),
            ],
          ),
        ),
      );
}

class _AddItemPage extends StatefulWidget {
  const _AddItemPage({required this.service, required this.simulation});
  final TenurAppService service;
  final bool simulation;
  @override
  State<_AddItemPage> createState() => _AddItemPageState();
}

class _AddItemPageState extends State<_AddItemPage> {
  final _name = TextEditingController();
  final _price = TextEditingController();
  final _fee = TextEditingController();
  final _benchmark = TextEditingController();
  CategoryPreset _preset = categoryPresets.first;
  int _years = 4;
  int _coolingOff = 0;
  bool _optional = false;

  @override
  void dispose() {
    _name.dispose();
    _price.dispose();
    _fee.dispose();
    _benchmark.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final name = _name.text.trim();
    final price =
        int.tryParse(_price.text.replaceAll('.', '').replaceAll(',', '')) ?? 0;
    if (name.isEmpty || price <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
          content: Text('Isi nama dan harga barang terlebih dahulu.')));
      return;
    }
    final override =
        int.tryParse(_benchmark.text.replaceAll('.', '').replaceAll(',', ''));
    await widget.service.addItem(
        id: DateTime.now().microsecondsSinceEpoch.toString(),
        name: name,
        category: _preset.id,
        purchasePrice: price,
        targetDays: _years * 365,
        benchmarkPrice: override,
        financingFee:
            int.tryParse(_fee.text.replaceAll('.', '').replaceAll(',', '')) ??
                0,
        simulation: widget.simulation,
        coolingOffDays: _coolingOff);
    if (mounted) Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
      appBar: AppBar(
          title: Text(widget.simulation ? 'Simulasi Baru' : 'Tambah Barang')),
      body: ListView(padding: const EdgeInsets.all(16), children: <Widget>[
        Text('Kategori', style: Theme.of(context).textTheme.labelMedium),
        const SizedBox(height: 8),
        PresetChips(
            presets: categoryPresets,
            selected: _preset.id,
            onSelected: (value) => setState(() => _preset = value)),
        const SizedBox(height: 16),
        TextField(
            controller: _name,
            textInputAction: TextInputAction.next,
            decoration: const InputDecoration(
                labelText: 'Nama barang', hintText: 'Contoh: Kursi kerja')),
        TextField(
            controller: _price,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(labelText: 'Harga beli (Rp)')),
        const SizedBox(height: 12),
        Text('Durasi komitmen: $_years tahun'),
        Slider(
            value: _years.toDouble(),
            min: 1,
            max: 20,
            divisions: 19,
            label: '$_years tahun',
            onChanged: (value) => setState(() => _years = value.round())),
        SwitchListTile(
            contentPadding: EdgeInsets.zero,
            title: const Text('Tampilkan pilihan opsional'),
            value: _optional,
            onChanged: (value) => setState(() => _optional = value)),
        if (_optional) ...<Widget>[
          TextField(
              controller: _fee,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                  labelText: 'Bunga / biaya admin cicilan (Rp)')),
          TextField(
              controller: _benchmark,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                  labelText:
                      'Pembanding murah (otomatis ${formatIdr((_preset.benchmarkPrice))})')),
          if (widget.simulation)
            DropdownButtonFormField<int>(
                value: _coolingOff,
                decoration:
                    const InputDecoration(labelText: 'Cooling-off timer'),
                items: const <DropdownMenuItem<int>>[
                  DropdownMenuItem<int>(value: 0, child: Text('Tanpa jeda')),
                  DropdownMenuItem<int>(value: 3, child: Text('3 hari')),
                  DropdownMenuItem<int>(value: 7, child: Text('7 hari')),
                  DropdownMenuItem<int>(value: 30, child: Text('30 hari'))
                ],
                onChanged: (value) => setState(() => _coolingOff = value ?? 0)),
        ],
        const SizedBox(height: 20),
        SizedBox(
            height: 52,
            child: ElevatedButton(
                onPressed: _submit,
                child: Text(widget.simulation
                    ? 'Simpan Simulasi'
                    : 'Aktifkan Barang'))),
      ]));
}

class _DetailPage extends StatefulWidget {
  const _DetailPage(
      {required this.service,
      required this.item,
      required this.snapshot,
      required this.onChanged});
  final TenurAppService service;
  final TenurItem item;
  final ValuationSnapshot snapshot;
  final Future<void> Function() onChanged;
  @override
  State<_DetailPage> createState() => _DetailPageState();
}

class _DetailPageState extends State<_DetailPage> {
  late TenurItem _item = widget.item;
  late ValuationSnapshot _snapshot = widget.snapshot;
  List<MaintenanceEntry> _maintenance = <MaintenanceEntry>[];

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    _maintenance = await widget.service.repository.listMaintenance(_item.id);
    _snapshot = await widget.service.valuation(_item.id);
    if (mounted) setState(() {});
  }

  Future<void> _addMaintenance() async {
    final amount = TextEditingController();
    final note = TextEditingController();
    final save = await showDialog<bool>(
        context: context,
        builder: (_) => AlertDialog(
                title: const Text('Catat servis'),
                content:
                    Column(mainAxisSize: MainAxisSize.min, children: <Widget>[
                  TextField(
                      controller: amount,
                      keyboardType: TextInputType.number,
                      decoration:
                          const InputDecoration(labelText: 'Biaya (Rp)')),
                  TextField(
                      controller: note,
                      decoration: const InputDecoration(labelText: 'Catatan'))
                ]),
                actions: <Widget>[
                  TextButton(
                      onPressed: () => Navigator.pop(context, false),
                      child: const Text('Batal')),
                  ElevatedButton(
                      onPressed: () => Navigator.pop(context, true),
                      child: const Text('Simpan'))
                ]));
    if (save == true) {
      final value =
          int.tryParse(amount.text.replaceAll('.', '').replaceAll(',', '')) ??
              0;
      if (value > 0) {
        await widget.service.addMaintenance(
            id: DateTime.now().microsecondsSinceEpoch.toString(),
            itemId: _item.id,
            amount: value,
            note: note.text.trim());
      }
      await _load();
      await widget.onChanged();
    }
    amount.dispose();
    note.dispose();
  }

  Future<void> _retire() async {
    ItemStatus? status;
    final resale = TextEditingController();
    final selected = await showModalBottomSheet<ItemStatus>(
        context: context,
        builder: (sheetContext) => StatefulBuilder(
            builder: (_, setSheetState) => Padding(
                padding: EdgeInsets.only(
                    left: 16,
                    right: 16,
                    top: 16,
                    bottom: MediaQuery.of(context).viewInsets.bottom + 24),
                child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: <Widget>[
                      Text('Tutup ${_item.name}',
                          style: Theme.of(context).textTheme.titleMedium),
                      const SizedBox(height: 12),
                      RadioListTile<ItemStatus>(
                          value: ItemStatus.retiredCompleted,
                          groupValue: status,
                          title: const Text('Tuntas / Zona Bonus'),
                          onChanged: (value) =>
                              setSheetState(() => status = value)),
                      RadioListTile<ItemStatus>(
                          value: ItemStatus.retiredBrokenUpgrade,
                          groupValue: status,
                          title: const Text('Putus Dini – Ganti/Bosan'),
                          onChanged: (value) =>
                              setSheetState(() => status = value)),
                      RadioListTile<ItemStatus>(
                          value: ItemStatus.retiredForceMajeure,
                          groupValue: status,
                          title: const Text('Putus Dini – Rusak/Hilang'),
                          onChanged: (value) =>
                              setSheetState(() => status = value)),
                      TextField(
                          controller: resale,
                          keyboardType: TextInputType.number,
                          decoration: const InputDecoration(
                              labelText: 'Harga jual / trade-in realisasi (Rp)',
                              helperText: 'Hanya dicatat saat barang ditutup')),
                      const SizedBox(height: 8),
                      ElevatedButton(
                          onPressed: status == null
                              ? null
                              : () => Navigator.pop(sheetContext, status),
                          child: const Text('Simpan penutupan')),
                    ]))));
    if (selected != null) {
      final value =
          int.tryParse(resale.text.replaceAll('.', '').replaceAll(',', ''));
      _item =
          await widget.service.retire(_item.id, selected, resaleValue: value);
      await _load();
      await widget.onChanged();
    }
    resale.dispose();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
      appBar: AppBar(
          title:
              Text(_item.name, maxLines: 1, overflow: TextOverflow.ellipsis)),
      body: ListView(padding: const EdgeInsets.all(16), children: <Widget>[
        Text('${formatIdr(_snapshot.currentCostPerDay)}/hari',
            style: TenurTheme.metric(28)),
        const SizedBox(height: 4),
        Text(_phaseLabel(_snapshot.phase),
            style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: 12),
        DualMarkerProgressBar(
            progress: _snapshot.daysOwned / _item.targetDays,
            breakEven: _snapshot.breakEvenDays / _item.targetDays,
            targetDays: _item.targetDays),
        const SizedBox(height: 16),
        Card(
            child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text('Perbandingan 2 lapis',
                          style: Theme.of(context).textTheme.titleMedium),
                      const SizedBox(height: 8),
                      Text('TCO efektif  ${formatIdr(_snapshot.effectiveTco)}'),
                      Text(
                          'Target ${formatIdr(_snapshot.targetCostPerDay)}/hari'),
                      Text(
                          'Lawan barang murah ${formatIdr(_snapshot.cheapDailyRate)}/hari'),
                      Text(_snapshot.bonusSavings > 0
                          ? 'Zona Bonus ${formatIdr(_snapshot.bonusSavings)}'
                          : 'Impas dalam ${_snapshot.breakEvenDays} hari')
                    ]))),
        const SizedBox(height: 16),
        Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              Text('Log perawatan',
                  style: Theme.of(context).textTheme.titleMedium),
              TextButton.icon(
                  onPressed: _item.status == ItemStatus.active
                      ? _addMaintenance
                      : null,
                  icon: const Icon(Icons.add),
                  label: const Text('Catat Servis'))
            ]),
        if (_maintenance.isEmpty)
          const Text('Belum ada catatan servis.',
              style: TextStyle(color: TenurColors.muted))
        else
          ..._maintenance.map((entry) => ListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(entry.note.isEmpty ? 'Servis' : entry.note),
              subtitle: Text(
                  '${entry.date.day}/${entry.date.month}/${entry.date.year}'),
              trailing: Text(formatIdr(entry.amount)))),
        const SizedBox(height: 16),
        if (_item.status == ItemStatus.active)
          OutlinedButton(
              onPressed: _retire,
              child: const Text('Pensiunkan / Tutup Barang')),
      ]));
}

class _SettingsPage extends StatelessWidget {
  const _SettingsPage({required this.service, required this.onChanged});
  final TenurAppService service;
  final Future<void> Function() onChanged;
  Future<void> _export(BuildContext context) async {
    final json = await service.exportBackup();
    await Share.share(json, subject: 'Tenur backup JSON');
  }

  Future<void> _import(BuildContext context) async {
    final messenger = ScaffoldMessenger.of(context);
    final result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: <String>['json'],
        withData: true);
    if (result == null) return;
    final bytes = result.files.single.bytes;
    if (bytes == null) return;
    try {
      await service.importBackup(String.fromCharCodes(bytes));
      await onChanged();
      messenger.showSnackBar(
          const SnackBar(content: Text('Backup berhasil diimpor.')));
    } catch (_) {
      messenger.showSnackBar(const SnackBar(
          content: Text('Backup tidak valid. Data lokal tidak diubah.')));
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
      appBar: AppBar(title: const Text('Pengaturan & Backup')),
      body: ListView(padding: const EdgeInsets.all(16), children: <Widget>[
        Card(
            child: Column(children: <Widget>[
          ListTile(
              leading: const Icon(Icons.upload_file),
              title: const Text('Ekspor backup JSON'),
              subtitle: const Text('Bagikan seluruh portofolio dan riwayat'),
              onTap: () => _export(context)),
          ListTile(
              leading: const Icon(Icons.download),
              title: const Text('Impor backup JSON'),
              subtitle: const Text('Validasi lalu ganti data lokal'),
              onTap: () => _import(context))
        ])),
        const SizedBox(height: 12),
        const Text(
            'Tenur menyimpan data di perangkat dan tidak membutuhkan akun.',
            textAlign: TextAlign.center)
      ]));
}

String _statusLabel(ItemStatus status) {
  switch (status) {
    case ItemStatus.retiredCompleted:
      return 'Tuntas / Zona Bonus';
    case ItemStatus.retiredBrokenUpgrade:
      return 'Putus Dini – Ganti/Bosan';
    case ItemStatus.retiredForceMajeure:
      return 'Putus Dini – Rusak/Hilang';
    default:
      return 'Aktif';
  }
}

String _phaseLabel(ItemPhase phase) {
  switch (phase) {
    case ItemPhase.progress:
      return 'Aktif · menuju impas';
    case ItemPhase.breakEvenReached:
      return 'Impas tercapai';
    case ItemPhase.bonusZone:
      return 'Zona Bonus';
  }
}
