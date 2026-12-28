#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Google
    import Google_VertexAI_Types_1
    import JSON
    import Testing

    extension Allocations {
        @Test
        func `Indirect value and its coder`() {
            Self.record("Google.VertexAI.Indirect.init(_:)", expected: 1) {
                Benchmark.consume(Google.VertexAI.Indirect("a"))
            }
            let bytes: [Byte] = [Byte(bitPattern: 0x22), Byte(bitPattern: 0x61), Byte(bitPattern: 0x22)]
            let coder = Google.VertexAI.Indirect<String>.coder
            Self.record("Google.VertexAI.Indirect.Codec.parse(_:)", expected: 1) {
                let span = bytes.span
                var input = JSON.Span.Stream(span)
                do throws(JSON.Error) {
                    Benchmark.consume(try coder.parse(&input))
                } catch {}
            }
        }
    }
#endif
