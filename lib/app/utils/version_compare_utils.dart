class VersionCompareUtils {
  static _ParsedVersion _parseVersion(String ver) {
    var clean = ver.trim();
    if (clean.startsWith('v') || clean.startsWith('V')) {
      clean = clean.substring(1);
    }

    int? plusBuild;
    final plusIdx = clean.indexOf('+');
    if (plusIdx >= 0) {
      plusBuild = int.tryParse(clean.substring(plusIdx + 1).trim());
      clean = clean.substring(0, plusIdx);
    }

    String? preRelease;
    final dashIdx = clean.indexOf('-');
    if (dashIdx >= 0) {
      preRelease = clean.substring(dashIdx + 1).trim();
      if (preRelease.isEmpty) {
        preRelease = null;
      }
      clean = clean.substring(0, dashIdx);
    }

    final nums = clean
        .split('.')
        .map((e) => int.tryParse(e.trim()) ?? 0)
        .toList();
    if (nums.length == 3 && plusBuild != null) {
      nums.add(plusBuild);
      plusBuild = null;
    }

    return _ParsedVersion(
      nums: nums,
      preRelease: preRelease,
      extraBuild: plusBuild ?? 0,
    );
  }

  static int _comparePreRelease(String? a, String? b) {
    if (a == null && b == null) return 0;
    if (a != null && b == null) return -1;
    if (a == null && b != null) return 1;

    final aParts = a!.split('.');
    final bParts = b!.split('.');
    final maxLen = aParts.length > bParts.length ? aParts.length : bParts.length;
    for (int i = 0; i < maxLen; i++) {
      if (i >= aParts.length) return -1;
      if (i >= bParts.length) return 1;
      final aInt = int.tryParse(aParts[i]);
      final bInt = int.tryParse(bParts[i]);
      if (aInt != null && bInt != null) {
        final cmp = aInt.compareTo(bInt);
        if (cmp != 0) return cmp;
      } else if (aInt != null && bInt == null) {
        return -1;
      } else if (aInt == null && bInt != null) {
        return 1;
      } else {
        final cmp = aParts[i].compareTo(bParts[i]);
        if (cmp != 0) return cmp;
      }
    }
    return 0;
  }

  static int compareVersion(String ver1, String ver2) {
    final p1 = _parseVersion(ver1);
    final p2 = _parseVersion(ver2);

    // Compare major.minor.patch first
    for (int i = 0; i < 3; i++) {
      final n1 = i < p1.nums.length ? p1.nums[i] : 0;
      final n2 = i < p2.nums.length ? p2.nums[i] : 0;
      if (n1 < n2) return -1;
      if (n1 > n2) return 1;
    }

    // Compare pre-release identifiers before trailing build segments
    final preCmp = _comparePreRelease(p1.preRelease, p2.preRelease);
    if (preCmp != 0) return preCmp;

    // Compare 4th+ numeric segments / build numbers
    final maxLen = p1.nums.length > p2.nums.length ? p1.nums.length : p2.nums.length;
    for (int i = 3; i < maxLen; i++) {
      final n1 = i < p1.nums.length ? p1.nums[i] : 0;
      final n2 = i < p2.nums.length ? p2.nums[i] : 0;
      if (n1 < n2) return -1;
      if (n1 > n2) return 1;
    }

    if (p1.extraBuild < p2.extraBuild) return -1;
    if (p1.extraBuild > p2.extraBuild) return 1;
    return 0;
  }
}

class _ParsedVersion {
  final List<int> nums;
  final String? preRelease;
  final int extraBuild;

  _ParsedVersion({
    required this.nums,
    required this.preRelease,
    required this.extraBuild,
  });
}
