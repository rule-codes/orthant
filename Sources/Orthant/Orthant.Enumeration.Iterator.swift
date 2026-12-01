import Cardinal
import Ordinal

extension Orthant.Enumeration {
    public struct Iterator: Sendable {
        @usableFromInline
        var current: UInt = 0

        @usableFromInline
        let end: UInt

        @usableFromInline
        init(end: UInt) {
            self.end = end
        }
    }
}
