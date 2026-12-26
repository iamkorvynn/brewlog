/// Stored equipment type codes for standalone brewing gear.
enum EquipmentType {
  grinder('grinder', 'Grinder'),
  kettle('kettle', 'Kettle'),
  brewer('brewer', 'Brewer'),
  scale('scale', 'Scale'),
  other('other', 'Other');

  const EquipmentType(this.code, this.label);

  final String code;
  final String label;

  static EquipmentType fromCode(String? code) {
    for (final value in EquipmentType.values) {
      if (value.code == code) return value;
    }
    return EquipmentType.other;
  }

  static bool isValidCode(String? code) {
    return EquipmentType.values.any((value) => value.code == code);
  }
}
