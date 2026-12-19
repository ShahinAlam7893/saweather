DateTime parseApiTime(String s) {
  final parts = s.split(' ');
  final d = parts[0].split('-').map(int.parse).toList();
  final t = parts.length > 1
      ? parts[1].split(':').map(int.parse).toList()
      : [0, 0];
  return DateTime(d[0], d[1], d[2], t[0], t[1]);
}