#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Orthant
    import Testing

    extension Allocations {
        static let first = Orthant<3>(repeating: .positive)
        static let second = Orthant<3>([.positive, .negative, .positive])
        static let enumeration: Orthant<3>.Enumeration? = {
            do { return try Orthant<3>.allCases } catch { return nil }
        }()

        @Test
        func `Orthant less by hand`() {
            Self.record("Orthant.<(_:_:)", expected: 0) { Benchmark.consume(Self.first < Self.second) }
        }

        @Test
        func `Orthant less or equal by hand`() {
            Self.record("Orthant.<=(_:_:)", expected: 0) { Benchmark.consume(Self.first <= Self.second) }
        }

        @Test
        func `Orthant equal by hand`() {
            Self.record("Orthant.==(_:_:)", expected: 0) { Benchmark.consume(Self.first == Self.second) }
        }

        @Test
        func `Orthant greater by hand`() {
            Self.record("Orthant.>(_:_:)", expected: 0) { Benchmark.consume(Self.first > Self.second) }
        }

        @Test
        func `Orthant greater or equal by hand`() {
            Self.record("Orthant.>=(_:_:)", expected: 0) { Benchmark.consume(Self.first >= Self.second) }
        }

        @Test
        func `Orthant hash by hand`() {
            Self.record("Orthant.hash(into:)", expected: 0) {
                var hasher = Hasher()
                Self.second.hash(into: &hasher)
                Benchmark.consume(hasher.finalize())
            }
        }

        @Test
        func `Orthant init directions by hand`() {
            Self.record("Orthant.init(_: InlineArray<N, Direction>)", expected: 0) {
                Benchmark.consume(Orthant<3>([.negative, .negative, .positive]))
            }
        }

        @Test
        func `Orthant init closure by hand`() {
            Self.record("Orthant.init(_: (Int) -> Direction)", expected: 0) {
                Benchmark.consume(Orthant<3> { index in index == 1 ? .negative : .positive })
            }
        }

        @Test
        func `Orthant init ordinal by hand`() {
            Self.record("Orthant.init(ordinal:)", expected: 0) {
                do { Benchmark.consume(try Orthant<3>(ordinal: Ordinal(5))) } catch {}
            }
        }

        @Test
        func `Orthant init repeating by hand`() {
            Self.record("Orthant.init(repeating:)", expected: 0) {
                Benchmark.consume(Orthant<3>(repeating: .negative))
            }
        }

        @Test
        func `Orthant opposite by hand`() {
            Self.record("Orthant.opposite", expected: 0) { Benchmark.consume(Self.second.opposite) }
        }

        @Test
        func `Orthant all cases by hand`() {
            Self.record("Orthant.allCases", expected: 0) { do { Benchmark.consume(try Orthant<3>.allCases) } catch {} }
        }

        @Test
        func `Orthant count by hand`() {
            Self.record("Orthant.count", expected: 0) { do { Benchmark.consume(try Orthant<3>.count) } catch {} }
        }

        @Test
        func `Orthant ordinal by hand`() {
            Self.record("Orthant.ordinal", expected: 0) { do { Benchmark.consume(try Self.second.ordinal) } catch {} }
        }

        @Test
        func `Orthant enumeration element by hand`() {
            Self.record("Orthant.Enumeration.element(at:)", expected: 0) {
                Benchmark.consume(Self.enumeration?.element(at: Ordinal(3)))
            }
        }

        @Test
        func `Orthant enumeration make iterator by hand`() {
            Self.record("Orthant.Enumeration.makeIterator()", expected: 0) {
                Benchmark.consume(Self.enumeration?.makeIterator())
            }
        }

        @Test
        func `Orthant enumeration iterator next by hand`() {
            Self.record("Orthant.Enumeration.Iterator.next()", expected: 0) {
                var iterator = Self.enumeration?.makeIterator()
                Benchmark.consume(iterator?.next())
            }
        }
    }
#endif
