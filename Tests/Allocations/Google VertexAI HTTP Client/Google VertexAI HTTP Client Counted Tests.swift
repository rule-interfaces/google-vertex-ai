#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Google_VertexAI
    import Google_VertexAI_HTTP_Client
    import HTTP
    import HTTP_Client
    import IETF_RFC_3986
    import IETF_RFC_6750
    import IETF_RFC_9110
    import Testing

    extension Allocations {
        @Test
        func `Client with an access token or a key`() throws {
            let network = HTTP.Client { _ throws(HTTP.Client.Error) in
                IETF.RFC.`9110`.Message.Response(status: .ok, headers: [], content: [])
            }
            let access = try IETF.RFC.`6750`.Bearer(token: "invented")
            let key = try Google.VertexAI.Key("invented")
            let origin = IETF.RFC.`3986`.URI(unchecked: "https://aiplatform.googleapis.com")
            Self.record("Google.VertexAI.client(access:origin:over:)", expected: 14) {
                do throws(IETF.RFC.`9110`.Field.Error) {
                    Benchmark.consume(try Google.VertexAI.client(access: access, origin: origin, over: network))
                } catch {}
            }
            Self.record("Google.VertexAI.client(key:origin:over:)", expected: 14) {
                Benchmark.consume(Google.VertexAI.client(key: key, origin: origin, over: network))
            }
        }
    }
#endif
