public import Cardinal
public import Ordinal

extension Orthant.Enumeration {
    public struct Iterator: Sendable {
        @usableFromInline
        var current: Ordinal = .zero

        @usableFromInline
        let end: Cardinal

        @usableFromInline
        init(end: Cardinal) {
            self.end = end
        }
    }
}

extension Orthant.Enumeration.Iterator: Swift::IteratorProtocol {
    @inlinable
    public mutating func next() -> Orthant<N>? {
        guard current < end else { return nil }
        let orthant = Orthant<N>(_ordinal: current)
        current = current.successor.saturating()
        return orthant
    }
}
