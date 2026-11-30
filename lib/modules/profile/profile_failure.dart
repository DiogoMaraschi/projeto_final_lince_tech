/// Lists failures that can happen while working with the shop profile.
enum ProfileFailure {
  /// The profile could not be saved.
  saveFailed,
  /// The profile needs valid map coordinates.
  profileCoordinatesMissing,
  /// The profile could not be found.
  profileNotFound,
  /// A profile is already registered.
  profileAlreadyRegistered,
  /// The profile could not be loaded.
  loadFailed,
}
