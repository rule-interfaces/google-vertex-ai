import Google_VertexAI
import Google_VertexAI_Test_Support
import Testing

@Suite struct `Google.VertexAI.API.Laws Tests` {}

extension `Google.VertexAI.API.Laws Tests` {
    static let calls: [(call: Google.VertexAI.API.Call, method: HTTP.Method, target: String)] = [
        (
            .publishers(.models(.generateContent(.init(publisherId: "google", modelId: "m", .init(), .init(contents: []))))),
            .post,
            "/v1/publishers/google/models/m:generateContent"
        ),
        (.publishers(.models(.get(.init(publisherId: "google", modelId: "m", .init())))), .get, "/v1/publishers/google/models/m"),
    ]

    @Test(arguments: calls)
    func `a call type is named, sent to its address and read back through the public import`(
        call: Google.VertexAI.API.Call,
        method: HTTP.Method,
        target: String
    ) throws {
        let request = try Google.VertexAI.API.router.request(for: call)
        #expect(request.method == method)
        #expect(request.target.reference == target)
        #expect(try Google.VertexAI.API.Laws.reads(call))
    }
}
