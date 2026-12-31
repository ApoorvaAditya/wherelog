/// The kinds of places that can be marked.
enum PlaceKind {
  /// A country, such as France.
  country,

  /// One of the 50 US states, DC or a US territory.
  usState,

  /// A US county or county equivalent (parish, borough, independent city).
  usCounty,

  /// A first-level region of a country other than the US, such as Ontario.
  region,

  /// A city or town anywhere.
  city,
}
