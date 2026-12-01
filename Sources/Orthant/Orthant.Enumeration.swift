public import Cardinal
public import Ordinal

extension Orthant {
    public struct Enumeration: Sendable {
        public let count: Cardinal

        @usableFromInline
        init(count: Cardinal) {
            self.count = count
        }
    }

    @inlinable
    public static var allCases: Enumeration {
        get throws(Error) {
            Enumeration(count: try count)
        }
    }
}

extension Orthant.Enumeration {
}

extension Orthant.Enumeration {
    @inlinable
    public func element(at ordinal: Ordinal) -> Orthant? {
        guard ordinal.rawValue < count.rawValue else { return nil }
        return Orthant(_ordinal: ordinal)
    }
}

extension Orthant.Enumeration: Swift::Sequence {
    @inlinable
    public func makeIterator() -> Iterator {
        Iterator(end: count.rawValue)
    }
}
