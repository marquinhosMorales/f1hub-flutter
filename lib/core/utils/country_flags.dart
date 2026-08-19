import 'package:flag/flag.dart';
import 'package:flutter/material.dart';

/// Maps nationality / country names (as returned by the F1 API) to their
/// ISO 3166-1 alpha-2 code, so they can be rendered with the `flag` package.
const Map<String, String> _countryToIsoCode = {
  'argentina': 'AR',
  'australia': 'AU',
  'austria': 'AT',
  'azerbaijan': 'AZ',
  'bahrain': 'BH',
  'belgium': 'BE',
  'brazil': 'BR',
  'canada': 'CA',
  'china': 'CN',
  'colombia': 'CO',
  'denmark': 'DK',
  'dutch': 'NL',
  'finland': 'FI',
  'france': 'FR',
  'germany': 'DE',
  'great britain': 'GB',
  'hungary': 'HU',
  'india': 'IN',
  'indonesia': 'ID',
  'ireland': 'IE',
  'italy': 'IT',
  'japan': 'JP',
  'malaysia': 'MY',
  'mexico': 'MX',
  'monaco': 'MC',
  'netherlands': 'NL',
  'new zealand': 'NZ',
  'poland': 'PL',
  'portugal': 'PT',
  'qatar': 'QA',
  'russia': 'RU',
  'saudi arabia': 'SA',
  'singapore': 'SG',
  'south africa': 'ZA',
  'spain': 'ES',
  'sweden': 'SE',
  'switzerland': 'CH',
  'thailand': 'TH',
  'united arab emirates': 'AE',
  'united kingdom': 'GB',
  'united states': 'US',
  'usa': 'US',
  'venezuela': 'VE',
};

/// Returns the ISO 3166-1 alpha-2 code for the given nationality/country
/// name, or null if no mapping is known.
String? isoCodeForCountry(String? country) {
  if (country == null) return null;
  final normalized = country.trim().toLowerCase();
  return _countryToIsoCode[normalized];
}

/// Builds a flag widget for the given nationality/country name. Returns an
/// empty [SizedBox] if the country is unknown or unmapped.
Widget buildFlag(String? country, {double width = 24, double height = 16}) {
  final isoCode = isoCodeForCountry(country);
  if (isoCode == null) return const SizedBox.shrink();
  return Flag.fromString(
    isoCode.toLowerCase(),
    height: height,
    width: width,
    fit: BoxFit.cover,
  );
}
