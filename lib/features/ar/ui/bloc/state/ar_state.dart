class ArState {
  final bool isSupported;

  ArState({this.isSupported = false});

  ArState copyWith({bool? isSupported}) {
    return ArState(isSupported: isSupported ?? this.isSupported);
  }
}
