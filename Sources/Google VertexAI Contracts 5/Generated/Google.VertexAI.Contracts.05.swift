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

extension GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct RuntimeRevisions: RuntimeRevisions.Interface, Sendable {
        public protocol Interface {
            func query(
                projectId: String,
                locationId: String,
                reasoningEngineId: String,
                runtimeRevisionId: String,
                _ query: GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.RuntimeRevisions.Request.Query2,
                _ request: GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.RuntimeRevisions.Request.Query
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1QueryReasoningEngineResponse
            func streamQuery(
                projectId: String,
                locationId: String,
                reasoningEngineId: String,
                runtimeRevisionId: String,
                _ request: GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.RuntimeRevisions.Request.StreamQuery
            ) async throws(Google.VertexAI.Failure) -> Async.Sequence.Witness<[Byte], Google.VertexAI.Failure>
        }
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.RuntimeRevisions: HTTP.Interface {}

extension GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.RuntimeRevisions.Query: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "reasoningEngines"
        \.reasoningEngineId
        "runtimeRevisions"
        HTTP.Segment.Value<String>(ending: ":query")
        HTTP.Query.form(GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.RuntimeRevisions.Request.Query2.self)
        HTTP.Body.json(GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.RuntimeRevisions.Request.Query.self)
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.RuntimeRevisions.StreamQuery: HTTP.Streaming {
    public typealias Part = [Byte]

    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "reasoningEngines"
        \.reasoningEngineId
        "runtimeRevisions"
        HTTP.Segment.Value<String>(ending: ":streamQuery")
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "application/octet-stream"))
        HTTP.Body.json(GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.RuntimeRevisions.Request.StreamQuery.self)
    }

    public static var stream: HTTP.Reply.Stream { .init(.bytes(type: "application", subtype: "octet-stream")) }

    public static var parts: HTTP.Reply.Stream.Parts<Part> { .bytes }
}

extension GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.RuntimeRevisions {
    public enum Request {}
}

extension GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.RuntimeRevisions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Query2: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.RuntimeRevisions.Request {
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

extension GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.RuntimeRevisions.Request {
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
