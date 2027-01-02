#if HTTPClient
    import Byte
    import Google_VertexAI
    import Google_VertexAI_HTTP_Client
    import HTTP
    import HTTP_Client
    import HTTP_Client_Interface
    import HTTP_Router
    import IETF_RFC_3986
    import IETF_RFC_6750
    import IETF_RFC_9110
    import Synchronization
    import Testing

    @Suite struct `Google.VertexAI Client Tests` {}

    extension `Google.VertexAI Client Tests` {
        static let question = [
            Google.VertexAI.GoogleCloudAiplatformV1Content(parts: [.init(text: "Hello")], role: "user")
        ]

        @Test(
            arguments: [
                (location: nil, address: "https://aiplatform.googleapis.com"),
                (location: "europe-west4", address: "https://europe-west4-aiplatform.googleapis.com"),
                (location: "eu", address: "https://aiplatform.eu.rep.googleapis.com"),
            ] as [(location: String?, address: String)]
        )
        func `a request for content is one request with its method, address, token and body`(
            location: String?,
            address: String
        ) async throws {
            // SAFETY: a Mutex, not an actor: it guards only short appends and reads of this record, none across an await; no atomic holds a collection.
            let asked = Mutex<[HTTP.Router.Request]>([])
            let network = HTTP.Client.answered { request in
                asked.withLock { $0.append(request) }
                return HTTP.Router.Response(status: .ok, headers: [], content: [Byte](utf8: #"{"responseId":"7"}"#))
            }
            let access = try IETF.RFC.`6750`.Bearer(token: "invented")
            let client =
                if let location {
                    try Google.VertexAI.client(
                        access: access,
                        origin: try #require(Google.VertexAI.origin(location: location)),
                        over: network
                    )
                } else {
                    try Google.VertexAI.client(access: access, over: network)
                }

            let reply = try await Google.VertexAI.Path(Google.VertexAI.API(over: client)).project("p").location("l")
                .publisher("google").model("m").generateContent(contents: Self.question)

            #expect(reply.responseId == "7")
            #expect(asked.withLock { $0.count } == 1)
            let request = try #require(asked.withLock { $0.first })
            #expect(request.method == .post)
            #expect(request.target.reference == address + "/v1/projects/p/locations/l/publishers/google/models/m:generateContent")
            #expect(request.headers[.authorization].map(\.text) == ["Bearer invented"])
            #expect(request.headers[.contentType].map(\.text) == ["application/json"])
            #expect(
                String(decoding: request.content ?? [], as: UTF8.self)
                    == #"{"contents":[{"parts":[{"text":"Hello"}],"role":"user"}]}"#
            )
        }

        @Test
        func `an API key asks a publisher model without a project, in its own header`() async throws {
            // SAFETY: a Mutex, not an actor: it guards only short appends and reads of this record, none across an await; no atomic holds a collection.
            let asked = Mutex<[HTTP.Router.Request]>([])
            let network = HTTP.Client.answered { request in
                asked.withLock { $0.append(request) }
                return HTTP.Router.Response(status: .ok, headers: [], content: [Byte](utf8: "{}"))
            }
            let client = Google.VertexAI.client(key: try Google.VertexAI.Key("invented"), over: network)

            _ = try await Google.VertexAI.Path(Google.VertexAI.API(over: client)).publisher("google").model("m")
                .generateContent(contents: Self.question)

            let request = try #require(asked.withLock { $0.first })
            #expect(request.target.reference == "https://aiplatform.googleapis.com/v1/publishers/google/models/m:generateContent")
            #expect(request.headers[.init(unchecked: "x-goog-api-key")].map(\.text) == ["invented"])
            #expect(request.headers[.authorization].isEmpty)
        }

        @Test(arguments: ["Bad Region", "a.example.com/x", ""])
        func `a location that could name another host gives no address`(location: String) {
            #expect(Google.VertexAI.origin(location: location) == nil)
        }

        @Test
        func `a streamed reply arrives part by part and ends where Google closes it`() async throws {
            // SAFETY: a Mutex, not an actor: it guards only short appends and reads of this record, none across an await; no atomic holds a collection.
            let asked = Mutex<[HTTP.Router.Request]>([])
            let events = [
                #"data: {"candidates":[{"content":{"parts":[{"text":"Hel"}],"role":"model"}}]}"# + "\r\n\r\n",
                #"data: {"candidates":[{"content":{"parts":[{"text":"lo"}],"role":"model"},"finishReason":"STOP"}]}"#
                    + "\r\n\r\n",
            ]
            let network = HTTP.Client(
                streaming: .answered { request in
                    asked.withLock { $0.append(request) }
                    return IETF.RFC.`9110`.Message.Response(
                        status: .ok,
                        content: HTTP.Client.Body(chunks: events.map { [Byte](bitPatterns: $0.utf8) })
                    )
                }
            )
            let client = Google.VertexAI.client(key: try Google.VertexAI.Key("invented"), over: network)

            var texts: [String] = []
            var reasons: [Google.VertexAI.GoogleCloudAiplatformV1Candidate.FinishReason?] = []
            let parts = try await Google.VertexAI.Path(Google.VertexAI.API(over: client)).publisher("google").model("m")
                .streamGenerateContent(contents: Self.question)
            for try await part in parts {
                texts += part.candidates?.first?.content?.parts?.compactMap(\.text) ?? []
                reasons.append(part.candidates?.first?.finishReason)
            }

            #expect(texts == ["Hel", "lo"])
            #expect(reasons == [nil, .stop])
            let request = try #require(asked.withLock { $0.first })
            #expect(request.target.reference == "https://aiplatform.googleapis.com/v1/publishers/google/models/m:streamGenerateContent?alt=sse")
        }

        @Test
        func `a raw prediction gives the model's own reply part by part`() async throws {
            let chunks = ["{\"token\":\"Hel\"}\n", "{\"token\":\"lo\"}\n"].map { [Byte](utf8: $0) }
            let network = HTTP.Client(
                streaming: .answered { _ in
                    IETF.RFC.`9110`.Message.Response(status: .ok, content: HTTP.Client.Body(chunks: chunks))
                }
            )
            let client = Google.VertexAI.client(key: try Google.VertexAI.Key("invented"), over: network)

            var received: [[Byte]] = []
            let parts = try await Google.VertexAI.Path(Google.VertexAI.API(over: client))
                .project("p").location("l").publisher("google").model("m")
                .streamRawPredict(.init([Byte](utf8: "{}")))
            for try await part in parts { received.append(part) }

            #expect(received == chunks)
        }
    }
#endif
