#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Foundation
    import Orthant
    import Testing

    extension Allocations {
        static let encodedOrthant: Data = {
            do { return try JSONEncoder().encode(Self.second) } catch { return Data() }
        }()

        @Test
        func `Orthant encode by hand`() {
            let encoder = JSONEncoder()
            Self.record("Orthant.encode(to:)", expected: 40) {
                do { Benchmark.consume(try encoder.encode(Self.second)) } catch {}
            }
        }

        @Test
        func `Orthant decode by hand`() {
            let decoder = JSONDecoder()
            Self.record("Orthant.init(from:)", expected: 42) {
                do { Benchmark.consume(try decoder.decode(Orthant<3>.self, from: Self.encodedOrthant)) } catch {}
            }
        }
    }
#endif
