double sumBy<T>(Iterable<T> items, double Function(T) extractor) =>
    items.fold<double>(0, (sum, item) => sum + extractor(item));
