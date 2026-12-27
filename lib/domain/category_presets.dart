import '../core/contracts/models.dart';

const categoryPresets = <CategoryPreset>[
  CategoryPreset(
      id: 'gadget',
      label: 'Gadget / HP',
      targetDays: 1460,
      benchmarkPrice: 3500000,
      benchmarkLifespanDays: 640),
  CategoryPreset(
      id: 'laptop',
      label: 'Laptop / Kerja',
      targetDays: 1825,
      benchmarkPrice: 4500000,
      benchmarkLifespanDays: 913),
  CategoryPreset(
      id: 'furniture',
      label: 'Furnitur / Kasur',
      targetDays: 3285,
      benchmarkPrice: 3000000,
      benchmarkLifespanDays: 1095),
  CategoryPreset(
      id: 'fashion',
      label: 'Fashion / Sepatu',
      targetDays: 1825,
      benchmarkPrice: 2500000,
      benchmarkLifespanDays: 365),
  CategoryPreset(
      id: 'hobby',
      label: 'Gear Hobi',
      targetDays: 1825,
      benchmarkPrice: 3500000,
      benchmarkLifespanDays: 730),
  CategoryPreset(
      id: 'other',
      label: 'Lainnya',
      targetDays: 1825,
      benchmarkPrice: 3500000,
      benchmarkLifespanDays: 730),
];

CategoryPreset? presetForCategory(String id) {
  for (final preset in categoryPresets) {
    if (preset.id == id) return preset;
  }
  return null;
}

CategoryPreset presetForPrice(String id, int price) {
  final base = presetForCategory(id) ?? categoryPresets.last;
  final ratios = <String, double>{
    'gadget': .35,
    'laptop': .45,
    'furniture': .30,
    'fashion': .25,
    'hobby': .35,
    'other': .35
  };
  return CategoryPreset(
      id: base.id,
      label: base.label,
      targetDays: base.targetDays,
      benchmarkPrice: (price * (ratios[base.id] ?? .35)).round(),
      benchmarkLifespanDays: base.benchmarkLifespanDays);
}
