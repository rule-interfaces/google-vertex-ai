#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Google_VertexAI
    import IETF_RFC_3986
    import Testing

    extension Allocations {
        @Test
        func `Origin of a location`() {
            Self.record("Google.VertexAI.origin(location:)", expected: 5) {
                Benchmark.consume(Google.VertexAI.origin(location: "europe-west4"))
            }
        }
    }
#endif
