class Validators {
  static String? validateTitle(String? value) {
    final trimmed = value?.trim() ?? '';
    if (trimmed.isEmpty) {
      return 'Unesite naslov filma ili serije.';
    }
    if (trimmed.length < 2) {
      return 'Naslov mora imati barem 2 znaka.';
    }
    return null;
  }

  static String? validateYear(String? value) {
    final trimmed = value?.trim() ?? '';
    if (trimmed.isEmpty) {
      return 'Unesite godinu izdanja.';
    }
    final parsed = int.tryParse(trimmed);
    if (parsed == null) {
      return 'Godina mora biti cijeli broj.';
    }
    const minYear = 1888;
    const maxYear = 2030;
    if (parsed < minYear || parsed > maxYear) {
      return 'Godina mora biti u rasponu od $minYear do $maxYear.';
    }
    return null;
  }
}