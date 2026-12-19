import 'markets_entities.dart';

/// Plain readings of a price trend: how today compares with before, whether it
/// is a good day to buy, and which weekday is usually cheapest. Worked out on
/// the device from the points already loaded for the chart.
class TrendInsights {
  const TrendInsights._({
    required this.latest,
    required this.vsYesterday,
    required this.vsWeek,
    required this.vsMonth,
    required this.lowest,
    required this.highest,
    required this.average,
    required this.vsAverage,
    required this.cheapestWeekday,
    required this.daysCovered,
  });

  /// `null` when the range has no prices at all.
  static TrendInsights? of(PriceTrend trend) {
    final points = [...trend.points]..sort((a, b) => a.date.compareTo(b.date));
    if (points.isEmpty) return null;
    final latest = points.last;

    double? changeOver(int days) {
      final target = latest.date.subtract(Duration(days: days));
      final reference = points.lastWhere(
        (p) => !p.date.isAfter(target),
        orElse: () => points.first,
      );
      // Not enough history in this range to say anything about that far back.
      if (identical(reference, latest) || reference.date.isAfter(target)) {
        return null;
      }
      return _percent(latest.value, reference.value);
    }

    double? yesterday;
    if (points.length > 1) {
      yesterday = _percent(latest.value, points[points.length - 2].value);
    }

    final average =
        points.fold<num>(0, (sum, p) => sum + p.value) / points.length;
    var lowest = points.first, highest = points.first;
    for (final p in points) {
      if (p.value < lowest.value) lowest = p;
      if (p.value > highest.value) highest = p;
    }

    return TrendInsights._(
      latest: latest,
      vsYesterday: yesterday,
      vsWeek: changeOver(7),
      vsMonth: changeOver(30),
      lowest: lowest,
      highest: highest,
      average: average,
      vsAverage: average == 0 ? null : _percent(latest.value, average),
      cheapestWeekday: _cheapestWeekday(points, average),
      daysCovered: points.length,
    );
  }

  final TrendSample latest;

  /// Percent changes of the latest price; `null` without enough history.
  final double? vsYesterday;
  final double? vsWeek;
  final double? vsMonth;
  final TrendSample lowest;
  final TrendSample highest;
  final num average;

  /// Latest price against the range average, in percent.
  final double? vsAverage;

  /// `DateTime.weekday` (1 = Monday) that is usually cheapest, or `null` when
  /// the range is too short or the weekdays hardly differ.
  final int? cheapestWeekday;
  final int daysCovered;

  /// A price clearly under, near or over the range average.
  BuyTiming get timing {
    final v = vsAverage;
    if (v == null || daysCovered < 5) return BuyTiming.unknown;
    if (v <= -3) return BuyTiming.low;
    if (v >= 3) return BuyTiming.high;
    return BuyTiming.fair;
  }

  static double _percent(num now, num before) =>
      before == 0 ? 0 : ((now - before) / before * 100).toDouble();

  static int? _cheapestWeekday(List<TrendSample> points, num average) {
    if (points.length < 14 || average == 0) return null;
    final sums = <int, num>{};
    final counts = <int, int>{};
    for (final p in points) {
      sums[p.date.weekday] = (sums[p.date.weekday] ?? 0) + p.value;
      counts[p.date.weekday] = (counts[p.date.weekday] ?? 0) + 1;
    }
    int? best;
    num? bestAverage;
    for (final entry in sums.entries) {
      final n = counts[entry.key]!;
      if (n < 2) continue;
      final mean = entry.value / n;
      if (bestAverage == null || mean < bestAverage) {
        best = entry.key;
        bestAverage = mean;
      }
    }
    // A weekday only matters when it is clearly cheaper than the rest.
    if (best == null || bestAverage == null) return null;
    return (average - bestAverage) / average >= 0.02 ? best : null;
  }
}

enum BuyTiming { low, fair, high, unknown }
