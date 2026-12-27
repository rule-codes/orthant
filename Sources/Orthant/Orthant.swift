public import Cardinal
import Direction
public import Ordinal

public struct Orthant<let N: Int>: Sendable {

    public let directions: InlineArray<N, Direction>

    @inlinable
    public init(_ directions: InlineArray<N, Direction>) {
        self.directions = directions
    }
}

extension Orthant {

    @inlinable
    public init(repeating direction: Direction) {
        self.init(InlineArray<N, Direction>(repeating: direction))
    }

    @inlinable
    public init(_ direction: (Int) -> Direction) {
        self.init(InlineArray<N, Direction> { index in direction(index) })
    }
}

extension Orthant {

    @inlinable
    public var opposite: Orthant {
        Orthant(InlineArray<N, Direction> { index in directions[index].opposite })
    }
}

extension Orthant {

    @inlinable
    public static func == (lhs: Orthant, rhs: Orthant) -> Bool {
        for index in lhs.directions.indices {
            if lhs.directions[index] != rhs.directions[index] { return false }
        }
        return true
    }

    @inlinable
    public static func < (lhs: Orthant, rhs: Orthant) -> Bool {
        for index in lhs.directions.indices {
            let (left, right) = (lhs.directions[index], rhs.directions[index])
            if left != right { return left < right }
        }
        return false
    }

    @inlinable
    public static func <= (lhs: Orthant, rhs: Orthant) -> Bool { !(rhs < lhs) }

    @inlinable
    public static func > (lhs: Orthant, rhs: Orthant) -> Bool { rhs < lhs }

    @inlinable
    public static func >= (lhs: Orthant, rhs: Orthant) -> Bool { !(lhs < rhs) }

    @inlinable
    public func hash(into hasher: inout Hasher) {
        for index in directions.indices { hasher.combine(directions[index].sign) }
    }
}

extension Orthant {
    @inlinable
    public static var count: Cardinal {
        get throws(Error) {
            guard N >= 0, N < UInt.bitWidth else { throw .countOverflow }
            return Cardinal(UInt(1) << N)
        }
    }

    @inlinable
    public var ordinal: Ordinal {
        get throws(Error) {
            var bits = UInt(0)
            for index in directions.indices where directions[index] == .negative {
                guard index < UInt.bitWidth else { throw .ordinalOverflow }
                bits |= UInt(1) << index
            }
            return Ordinal(bits)
        }
    }

    @inlinable
    public init(ordinal: Ordinal) throws(Error) {
        if N < UInt.bitWidth {
            guard ordinal.rawValue < UInt(1) << N else {
                throw .ordinalOutOfBounds(ordinal)
            }
        }
        self.init(_ordinal: ordinal)
    }

    @usableFromInline
    init(_ordinal: Ordinal) {
        let bits = _ordinal.rawValue
        self.init(
            InlineArray<N, Direction> { index in
                index < UInt.bitWidth && bits & (UInt(1) << index) != 0 ? .negative : .positive
            }
        )
    }
}

#if !hasFeature(Embedded)
    extension Orthant: Swift::Codable {
        @inlinable
        public init(from decoder: any Decoder) throws {
            var container = try decoder.unkeyedContainer()
            guard N >= 0 else {
                throw DecodingError.dataCorruptedError(
                    in: container,
                    debugDescription: "No orthant has \(N) directions"
                )
            }
            self.init(try InlineArray<N, Direction> { _ in try container.decode(Direction.self) })
            guard container.isAtEnd else {
                throw DecodingError.dataCorruptedError(
                    in: container,
                    debugDescription: "Expected exactly \(N) orthant directions"
                )
            }
        }

        @inlinable
        public func encode(to encoder: any Encoder) throws {
            var container = encoder.unkeyedContainer()
            for index in directions.indices { try container.encode(directions[index]) }
        }
    }
#endif

extension Orthant: Swift::Comparable {}

extension Orthant: Swift::Equatable {}

extension Orthant: Swift::Hashable {}
