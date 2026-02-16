typedef VariantValues = Map<String, String>;

class CompoundVariant {
  final VariantValues when;
  final String className;

  const CompoundVariant({required this.when, required this.className});
}

class CvaConfig {
  final String base;
  final Map<String, Map<String, String>> variants;
  final VariantValues defaultVariants;
  final List<CompoundVariant> compoundVariants;

  const CvaConfig({
    required this.base,
    this.variants = const {},
    this.defaultVariants = const {},
    this.compoundVariants = const [],
  });
}

String cva(
  CvaConfig config, {
  VariantValues values = const {},
  String? className,
}) {
  final selected = <String, String>{...config.defaultVariants, ...values};
  final parts = <String>[config.base];

  config.variants.forEach((variantName, variantMap) {
    final key = selected[variantName];
    if (key == null) return;
    final resolved = variantMap[key];
    if (resolved != null && resolved.isNotEmpty) {
      parts.add(resolved);
    }
  });

  for (final compound in config.compoundVariants) {
    final matches = compound.when.entries.every(
      (entry) => selected[entry.key] == entry.value,
    );
    if (matches && compound.className.isNotEmpty) {
      parts.add(compound.className);
    }
  }

  if (className != null && className.isNotEmpty) {
    parts.add(className);
  }

  return parts.where((e) => e.trim().isNotEmpty).join(' ');
}
