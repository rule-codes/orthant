#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Foundation
    import Orthant
    import Testing

    extension Allocations {
        static let encodedOrthant = try! JSONEncoder().encode(Self.second)

        @Test
        func `Orthant encode by hand`() {
            let encoder = JSONEncoder()
            Self.record("Orthant.encode(to:)", expected: 40) {
                Benchmark.consume(try? encoder.encode(Self.second))
            }
        }

        @Test
        func `Orthant decode by hand`() {
            let decoder = JSONDecoder()
            Self.record("Orthant.init(from:)", expected: 42) {
                Benchmark.consume(try? decoder.decode(Orthant<3>.self, from: Self.encodedOrthant))
            }
        }
    }
#endif
