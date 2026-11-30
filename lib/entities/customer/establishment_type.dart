import 'package:flutter/material.dart';

import '../../l10n/app_localizations.dart';

/// Lists the types of customer businesses.
enum EstablishmentType {
  /// A gym or fitness center.
  academia,
  /// A school.
  escola,
  /// Any other type of business.
  outro;

  /// Returns the name shown for this type in the selected language.
  String translate(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return switch (this) {
      academia => l10n!.costumerCategoryGym,
      escola => l10n!.costumerCategorySchool,
      outro => l10n!.costumerCategoryOther,
    };
  }

  /// The value used to store this type in the database.
  String get databaseValue {
    return switch (this) {
      EstablishmentType.academia => 'academia',
      EstablishmentType.escola => 'escola',
      EstablishmentType.outro => 'outro',
    };
  }

  /// Creates a business type from its saved database value.
  static EstablishmentType fromDatabaseValue(String value) {
    return switch (value) {
      'academia' => EstablishmentType.academia,
      'escola' => EstablishmentType.escola,
      'outro' => EstablishmentType.outro,
      _ => throw ArgumentError('Tipo de estabelecimento inválido: $value'),
    };
  }
}
