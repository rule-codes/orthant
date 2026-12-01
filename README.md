# orthant

Use this package when you need to name one of the 2^N regions that the coordinate axes cut out of an `N`-dimensional space, with the dimension as a generic parameter. Each region is a choice of positive or negative sense on every axis. Start from `Orthant<N>`, and use `Orthant<N>.allCases` to visit every orthant of a dimension. When the dimension is fixed at 2 or 3 and you want named cases to switch over, use the quadrant and octant types from swift-sector instead. For the sense along a single axis, use `Direction` from swift-direction.

## Laws

- `opposite` reverses every axis, so it is an involution. `Orthant<0>` has exactly one orthant, and that orthant is its own opposite.
- Equality and hashing compare the orthants axis by axis. Ordering is lexicographic: axis 0 is the most significant, and on each axis negative sorts before positive.
- An orthant's ordinal sets bit `i` exactly when axis `i` is negative. The all-positive orthant is ordinal 0, and the all-negative orthant is 2^N − 1. `Orthant<N>.allCases` yields orthants in ascending ordinal order, which is not the order that `<` gives.
- `Orthant<N>.count` and `Orthant<N>.allCases` fail when 2^N does not fit in a `UInt`, which is the case from `N == UInt.bitWidth` upwards.
- `ordinal` fails only when a negative axis has an index of `UInt.bitWidth` or higher. A high-dimensional orthant whose negative axes are all below that index still has an exact ordinal.
- `Orthant<N>(ordinal:)` rejects an ordinal of 2^N or more. When 2^N exceeds `UInt`, every ordinal is accepted, and axes from `UInt.bitWidth` upwards are positive.
- `Orthant<N>.allCases` is lazy. Each orthant is computed from its ordinal on demand, and nothing is stored. `element(at:)` returns `nil` at or beyond `count`. An exhausted iterator keeps returning `nil`.
- An orthant encodes as an unkeyed sequence of exactly `N` directions, starting with axis 0. The dimension itself is not encoded. Decoding a sequence of any other length fails: a longer one with `DecodingError.dataCorrupted`, a shorter one with the decoder's own error for running out of elements. The `Codable` conformance is absent in Embedded Swift.
