#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Facet
    import Testing

    extension Allocations {
        static let lower = Facet<3>(axis: .primary, direction: .positive)
        static let upper = Facet<3>(axis: .secondary, direction: .negative)

        @Test
        func `Facet less by hand`() {
            Self.record("Facet.<(_:_:)", expected: 0) { Benchmark.consume(Self.lower < Self.upper) }
        }

        @Test
        func `Facet less or equal by hand`() {
            Self.record("Facet.<=(_:_:)", expected: 0) { Benchmark.consume(Self.lower <= Self.upper) }
        }

        @Test
        func `Facet equal by hand`() {
            Self.record("Facet.==(_:_:)", expected: 0) { Benchmark.consume(Self.lower == Self.upper) }
        }

        @Test
        func `Facet greater by hand`() {
            Self.record("Facet.>(_:_:)", expected: 0) { Benchmark.consume(Self.lower > Self.upper) }
        }

        @Test
        func `Facet greater or equal by hand`() {
            Self.record("Facet.>=(_:_:)", expected: 0) { Benchmark.consume(Self.lower >= Self.upper) }
        }

        @Test
        func `Facet count by hand`() {
            Self.record("Facet.count", expected: 0) { Benchmark.consume(Facet<3>.count) }
        }

        @Test
        func `Facet hash by hand`() {
            Self.record("Facet.hash(into:)", expected: 0) {
                var hasher = Hasher()
                Self.upper.hash(into: &hasher)
                Benchmark.consume(hasher.finalize())
            }
        }

        @Test
        func `Facet init unchecked by hand`() {
            Self.record("Facet.init(_unchecked:ordinal:)", expected: 0) {
                Benchmark.consume(Facet<3>(_unchecked: (), ordinal: Ordinal(3)))
            }
        }

        @Test
        func `Facet init axis direction by hand`() {
            Self.record("Facet.init(axis:direction:)", expected: 0) {
                Benchmark.consume(Facet<3>(axis: .tertiary, direction: .negative))
            }
        }

        @Test
        func `Facet opposite by hand`() {
            Self.record("Facet.opposite", expected: 0) { Benchmark.consume(Self.upper.opposite) }
        }

        @Test
        func `Facet ordinal by hand`() {
            Self.record("Facet.ordinal", expected: 0) { Benchmark.consume(Self.upper.ordinal) }
        }
    }
#endif
