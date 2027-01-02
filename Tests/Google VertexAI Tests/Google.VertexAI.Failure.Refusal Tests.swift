import Byte
import Google_VertexAI
import HTTP
import HTTP_Router
import Testing

@Suite struct `Google.VertexAI.Failure.Refusal Tests` {}

extension `Google.VertexAI.Failure.Refusal Tests` {
    static func answering(_ status: HTTP.Status, _ body: String) -> Google.VertexAI.Path {
        Google.VertexAI.Path(
            Google.VertexAI.API(sending: { _ in
                HTTP.Router.Response(status: status, headers: [], content: [Byte](utf8: body))
            })
        )
    }

    @Test
    func `a refusal keeps the status, Google's code, status, message and details`() async {
        let vertex = Self.answering(
            .forbidden,
            """
            {"error": {"code": 403, "status": "PERMISSION_DENIED", "message": "No access.",
                       "details": [{"@type": "type.googleapis.com/google.rpc.ErrorInfo"}]}}
            """
        )
        await #expect {
            _ = try await vertex.publisher("google").model("m").get()
        } throws: { error in
            guard case .refused(let status, let explanation)? = error as? Google.VertexAI.Failure else { return false }
            return status == .forbidden && explanation?.code == 403 && explanation?.status == "PERMISSION_DENIED"
                && explanation?.message == "No access." && explanation?.details?.count == 1
        }
    }

    @Test
    func `a refusal whose body is not Google's still gives its status`() async {
        let vertex = Self.answering(.serviceUnavailable, "try later")
        await #expect(throws: Google.VertexAI.Failure.refused(.serviceUnavailable, nil)) {
            _ = try await vertex.publisher("google").model("m").get()
        }
    }
}

extension `Google.VertexAI.Failure.Refusal Tests` {

    @Test
    func `a refusal inside a list keeps Google's explanation`() throws {
        var response = HTTP.Router.Response(
            status: .badRequest,
            headers: [],
            content: [Byte](utf8: #"[{"error": {"code": 400, "message": "Bad query.", "status": "INVALID_ARGUMENT"}}]"#)
        )
        let failure = try Google.VertexAI.Failure.Refusal().parse(&response)
        #expect(failure == .refused(.badRequest, .init(code: 400, message: "Bad query.", status: "INVALID_ARGUMENT")))
    }
}
