public import Async_Sequence
public import Byte
import Coder_Macros
public import Form
public import Form_Macros
public import Google_VertexAI_Types
public import Google_VertexAI_Types_1
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import HTTP_Router_Stream
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension GoogleVertexAIContracts8.ReasoningEngines {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct RuntimeRevisions: RuntimeRevisions.Interface, Sendable {
        public protocol Interface {
            func query(
                reasoningEngineId: String,
                runtimeRevisionId: String,
                _ query: GoogleVertexAIContracts8.ReasoningEngines.RuntimeRevisions.Request.Query2,
                _ request: GoogleVertexAIContracts8.ReasoningEngines.RuntimeRevisions.Request.Query
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1QueryReasoningEngineResponse
            func streamQuery(
                reasoningEngineId: String,
                runtimeRevisionId: String,
                _ request: GoogleVertexAIContracts8.ReasoningEngines.RuntimeRevisions.Request.StreamQuery
            ) async throws(Google.VertexAI.Failure) -> Async.Sequence.Witness<[Byte], Google.VertexAI.Failure>
        }
    }
}

extension GoogleVertexAIContracts8.ReasoningEngines.RuntimeRevisions: HTTP.Interface {}

extension GoogleVertexAIContracts8.ReasoningEngines.RuntimeRevisions.Query: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/reasoningEngines"
        \.reasoningEngineId
        "runtimeRevisions"
        HTTP.Segment.Value<String>(ending: ":query")
        HTTP.Query.form(GoogleVertexAIContracts8.ReasoningEngines.RuntimeRevisions.Request.Query2.self)
        HTTP.Body.json(GoogleVertexAIContracts8.ReasoningEngines.RuntimeRevisions.Request.Query.self)
    }
}

extension GoogleVertexAIContracts8.ReasoningEngines.RuntimeRevisions.StreamQuery: HTTP.Streaming {
    public typealias Part = [Byte]

    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/reasoningEngines"
        \.reasoningEngineId
        "runtimeRevisions"
        HTTP.Segment.Value<String>(ending: ":streamQuery")
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "application/octet-stream"))
        HTTP.Body.json(GoogleVertexAIContracts8.ReasoningEngines.RuntimeRevisions.Request.StreamQuery.self)
    }

    public static var stream: HTTP.Reply.Stream { .init(.bytes(type: "application", subtype: "octet-stream")) }

    public static var parts: HTTP.Reply.Stream.Parts<Part> { .bytes }
}

extension GoogleVertexAIContracts8.ReasoningEngines.RuntimeRevisions {
    public enum Request {}
}

extension GoogleVertexAIContracts8.ReasoningEngines.RuntimeRevisions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Query2: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts8.ReasoningEngines.RuntimeRevisions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Query: Hashable, Sendable, JSON.Coded {
        @Named("classMethod")
        public var classMethod: String?
        public var input: [String: JSON]?

        public init(classMethod: String? = nil, input: [String: JSON]? = nil) {
            self.classMethod = classMethod
            self.input = input
        }
    }
}

extension GoogleVertexAIContracts8.ReasoningEngines.RuntimeRevisions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StreamQuery: Hashable, Sendable, JSON.Coded {
        @Named("classMethod")
        public var classMethod: String?
        public var input: [String: JSON]?

        public init(classMethod: String? = nil, input: [String: JSON]? = nil) {
            self.classMethod = classMethod
            self.input = input
        }
    }
}
