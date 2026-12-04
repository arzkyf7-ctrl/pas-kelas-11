String formatRupiah(double value) {
  final s = value.round().toString();
  final formatted = s.replaceAllMapped(
    RegExp(r'\B(?=(\d{3})+(?!\d))'),
        (m) => '.',
  );
  return 'Rp $formatted';
}