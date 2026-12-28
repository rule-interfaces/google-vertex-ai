#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Google_VertexAI_Types_1
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("Google.VertexAI.Indirect.init(_:)", expected: 1) { Benchmark.consume(Google.VertexAI.Indirect<Swift.Int64>(1)) }
        }
    }
#endif
