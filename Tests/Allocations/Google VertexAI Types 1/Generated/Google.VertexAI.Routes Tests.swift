#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Byte
    import Google_VertexAI_Types_1
    import JSON
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("Google.VertexAI.Indirect.init(_:)", expected: 1) { Benchmark.consume(Google.VertexAI.Indirect<Swift.Int64>(1)) }
            do {
                let bytes = [Byte](utf8: "1")
                Self.record("Google.VertexAI.Indirect.Codec.parse(_:)", expected: 1) {
                    let span = bytes.span
                    var events = JSON.Span.Stream(span)
                    do { Benchmark.consume(try Google.VertexAI.Indirect<Swift.Int64>.coder.parse(&events)) } catch {}
                }
            }
            do {
                let coder = Google.VertexAI.Indirect<Swift.Int64>.coder
                let value = Google.VertexAI.Indirect<Swift.Int64>(1)
                var buffer = Google.VertexAI.Indirect<Swift.Int64>.Codec.Buffer()
                buffer.reserveCapacity(64)
                Self.record("Google.VertexAI.Indirect.Codec.serialize(_:into:)", expected: 0) { do { Benchmark.consume(try coder.serialize(value, into: &buffer)) } catch {} }
            }
        }
    }
#endif
