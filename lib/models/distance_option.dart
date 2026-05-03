class DistanceOption {
  final String label;
  final double meters;
  final bool isCustom;

  const DistanceOption({
    required this.label,
    required this.meters,
    this.isCustom = false,
  });

  static const DistanceOption custom = DistanceOption(
    label: 'Personalizada',
    meters: 0,
    isCustom: true,
  );
}
