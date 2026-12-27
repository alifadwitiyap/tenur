import 'package:flutter/material.dart';
import '../core/contracts/models.dart';
import '../theme/tenur_theme.dart';
import 'tenur_widgets.dart';

class TenurShell extends StatefulWidget {
  const TenurShell(
      {super.key, required this.items, this.onAdd, this.onSettings});
  final List<TenurItem> items;
  final VoidCallback? onAdd, onSettings;
  @override
  State<TenurShell> createState() => _TenurShellState();
}

class _TenurShellState extends State<TenurShell> {
  int tab = 0;
  @override
  Widget build(BuildContext context) {
    final titles = ['Portofolio', 'Simulasi', 'Riwayat'];
    return Scaffold(
        appBar: AppBar(title: Text(titles[tab]), actions: [
          IconButton(
              onPressed: widget.onSettings,
              icon: const Icon(Icons.settings_outlined),
              tooltip: 'Pengaturan')
        ]),
        body: IndexedStack(index: tab, children: [
          _Portfolio(items: widget.items, onTap: (_) {}),
          const _Simulation(),
          const _History()
        ]),
        bottomNavigationBar: BottomNavigationBar(
            currentIndex: tab,
            onTap: (v) => setState(() => tab = v),
            items: const [
              BottomNavigationBarItem(
                  icon: Icon(Icons.inventory_2_outlined), label: 'Portofolio'),
              BottomNavigationBarItem(
                  icon: Icon(Icons.query_stats), label: 'Simulasi'),
              BottomNavigationBarItem(
                  icon: Icon(Icons.history), label: 'Riwayat')
            ]),
        floatingActionButton: (tab < 2)
            ? FloatingActionButton.extended(
                onPressed: widget.onAdd,
                icon: const Icon(Icons.add),
                label: Text(tab == 0 ? 'Tambah Barang' : 'Simulasi Baru'))
            : null);
  }
}

class _Portfolio extends StatelessWidget {
  const _Portfolio({required this.items, required this.onTap});
  final List<TenurItem> items;
  final ValueChanged<TenurItem> onTap;
  @override
  Widget build(BuildContext context) {
    final burn = items.fold<int>(
        0, (s, i) => s + (i.purchasePrice / i.targetDays).round());
    return ListView(padding: const EdgeInsets.all(16), children: [
      RealityCheckHeader(dailyBurn: burn, completed: 4, broken: 1),
      const SizedBox(height: 16),
      if (items.isEmpty) _Empty(onAdd: () {}),
      ...items.map((item) => Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: ItemCard(
              item: item,
              snapshot: ValuationSnapshot(
                  effectiveTco: item.purchasePrice,
                  daysOwned: DateTime.now()
                      .difference(item.purchaseDate ?? DateTime.now())
                      .inDays,
                  currentCostPerDay: item.purchasePrice /
                      (DateTime.now()
                          .difference(item.purchaseDate ?? DateTime.now())
                          .inDays
                          .clamp(1, 99999)),
                  targetCostPerDay: item.purchasePrice / item.targetDays,
                  cheapDailyRate:
                      item.benchmarkPrice / item.benchmarkLifespanDays,
                  breakEvenDays: (item.purchasePrice /
                          (item.benchmarkPrice / item.benchmarkLifespanDays))
                      .round(),
                  bonusSavings: 0,
                  remainingCommitmentValue: item.purchasePrice,
                  phase: ItemPhase.progress),
              onTap: () => onTap(item))))
    ]);
  }
}

class _Empty extends StatelessWidget {
  const _Empty({required this.onAdd});
  final VoidCallback onAdd;
  @override
  Widget build(BuildContext context) => Card(
      child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(children: [
            const Icon(Icons.inventory_2_outlined, size: 36),
            const SizedBox(height: 12),
            const Text(
                'Belum ada barang aktif. Catat satu barang mahal yang ingin kamu pakai sampai tuntas.',
                textAlign: TextAlign.center),
            const SizedBox(height: 16),
            ElevatedButton(onPressed: onAdd, child: const Text('Tambah Barang'))
          ])));
}

class _Simulation extends StatelessWidget {
  const _Simulation();
  @override
  Widget build(BuildContext context) =>
      ListView(padding: const EdgeInsets.all(16), children: [
        Container(
            padding: const EdgeInsets.all(16),
            color: TenurColors.terracottaSoft,
            child: const Text(
                'Burn rate harian: Rp 24.500 → Rp 35.458/hari (+44%)')),
        const SizedBox(height: 16),
        const _Empty(onAdd: _noop)
      ]);
  static void _noop() {}
}

class _History extends StatelessWidget {
  const _History();
  @override
  Widget build(BuildContext context) =>
      ListView(padding: const EdgeInsets.all(16), children: [
        Card(
            child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: const [
                      _Score(
                          label: 'Tuntas',
                          value: '4',
                          color: TenurColors.brass),
                      _Score(
                          label: 'Ganti/Bosan',
                          value: '1',
                          color: TenurColors.terracotta),
                      _Score(
                          label: 'Rusak/Hilang',
                          value: '0',
                          color: TenurColors.slate)
                    ]))),
        const SizedBox(height: 16),
        Text('Belum ada arsip', style: Theme.of(context).textTheme.titleMedium)
      ]);
}

class _Score extends StatelessWidget {
  const _Score({required this.label, required this.value, required this.color});
  final String label, value;
  final Color color;
  @override
  Widget build(BuildContext context) => Column(children: [
        Text(value, style: TenurTheme.metric(24, color: color)),
        Text(label, style: Theme.of(context).textTheme.labelMedium)
      ]);
}

class ItemForm extends StatefulWidget {
  const ItemForm({super.key, this.simulation = false, this.onSubmit});
  final bool simulation;
  final ValueChanged<TenurItem>? onSubmit;
  @override
  State<ItemForm> createState() => _ItemFormState();
}

class _ItemFormState extends State<ItemForm> {
  final name = TextEditingController(), price = TextEditingController();
  CategoryPreset? preset;
  int years = 3;
  @override
  Widget build(BuildContext context) => Scaffold(
      appBar: AppBar(
          title: Text(widget.simulation ? 'Simulasi Baru' : 'Tambah Barang')),
      body: ListView(padding: const EdgeInsets.all(16), children: [
        PresetChips(presets: const [
          CategoryPreset(
              id: 'gadget',
              label: 'Gadget/HP',
              targetDays: 1095,
              benchmarkPrice: 5000000,
              benchmarkLifespanDays: 730),
          CategoryPreset(
              id: 'laptop',
              label: 'Laptop',
              targetDays: 1460,
              benchmarkPrice: 7000000,
              benchmarkLifespanDays: 1095),
          CategoryPreset(
              id: 'furniture',
              label: 'Furnitur',
              targetDays: 1825,
              benchmarkPrice: 4000000,
              benchmarkLifespanDays: 730)
        ], selected: preset?.id, onSelected: (p) => setState(() => preset = p)),
        const SizedBox(height: 20),
        TextField(
            controller: name,
            decoration: const InputDecoration(labelText: 'Nama barang')),
        TextField(
            controller: price,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(labelText: 'Harga beli (Rp)')),
        const SizedBox(height: 12),
        Text('Durasi komitmen: $years tahun'),
        Slider(
            value: years.toDouble(),
            min: 1,
            max: 20,
            divisions: 19,
            label: '$years tahun',
            onChanged: (v) => setState(() => years = v.round())),
        const ExpansionTile(title: Text('Pilihan opsional'), children: [
          ListTile(title: Text('Bunga / biaya admin cicilan (Rp)')),
          ListTile(title: Text('Pembanding barang murah'))
        ]),
        const SizedBox(height: 20),
        SizedBox(
            height: 52,
            child: ElevatedButton(
                onPressed: () {
                  final p = preset ??
                      const CategoryPreset(
                          id: 'other',
                          label: 'Lainnya',
                          targetDays: 1095,
                          benchmarkPrice: 5000000,
                          benchmarkLifespanDays: 730);
                  final amount =
                      int.tryParse(price.text.replaceAll('.', '')) ?? 0;
                  widget.onSubmit?.call(TenurItem(
                      id: DateTime.now().microsecondsSinceEpoch.toString(),
                      name: name.text,
                      category: p.label,
                      purchasePrice: amount,
                      purchaseDate: DateTime.now(),
                      targetDays: years * 365,
                      benchmarkPrice: p.benchmarkPrice,
                      benchmarkLifespanDays: p.benchmarkLifespanDays,
                      status: widget.simulation
                          ? ItemStatus.simulating
                          : ItemStatus.active));
                  Navigator.of(context).pop();
                },
                child: Text(
                    widget.simulation ? 'Simpan Simulasi' : 'Aktifkan Barang')))
      ]));
}
