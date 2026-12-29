# orthant

Use this package when you need to name one of the 2^N regions that the coordinate axes cut out of an N-dimensional space, with the dimension as a generic parameter.

Class: atom.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €2,000 a year.

## Install

- `.package(url: "https://github.com/rule-codes/orthant", branch: "main")`
- `.product(name: "Orthant", package: "orthant")`

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

## Products

- `Orthant` (library)

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### Orthant

- `Orthant` (struct)
- `Orthant.Enumeration` (struct)
- `Orthant.Enumeration.Iterator` (struct)
- `Orthant.Error` (enum)
