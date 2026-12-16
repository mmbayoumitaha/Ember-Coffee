class Fmt {
  Fmt._();

  static String price(double v) => '\$${v.toStringAsFixed(2)}';

  static String altitude(int meters) {
    final s = meters.toString();
    final buf = StringBuffer();
    for (var i = 0; i < s.length; i++) {
      if (i > 0 && (s.length - i) % 3 == 0) buf.write(',');
      buf.write(s[i]);
    }
    return '${buf}m';
  }
}
