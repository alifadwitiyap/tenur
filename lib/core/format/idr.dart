String formatIdr(num value, {bool compact = false}) {
  final n = value.round().abs();
  if (compact && n >= 10000000) {
    return 'Rp ${(n / 1000000).toStringAsFixed(1).replaceAll('.', ',')} jt';
  }
  if (compact && n >= 1000000) {
    return 'Rp ${(n / 1000000).toStringAsFixed(1).replaceAll('.', ',')} jt';
  }
  if (compact && n >= 100000) return 'Rp ${(n / 1000).round()} rb';
  final digits = n.toString();
  final out = StringBuffer();
  for (var i = 0; i < digits.length; i++) {
    if (i > 0 && (digits.length - i) % 3 == 0) out.write('.');
    out.write(digits[i]);
  }
  return 'Rp ${value < 0 ? '-' : ''}${out.toString()}';
}

String formatDays(int days) => 'Hari ke-$days';
