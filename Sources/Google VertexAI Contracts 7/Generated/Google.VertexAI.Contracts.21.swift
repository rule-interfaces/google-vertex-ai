import Coder_Macros
public import Form
public import Form_Macros
public import Google_VertexAI_Types
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension GoogleVertexAIContracts7 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Interactions: Interactions.Interface, Sendable {
        public protocol Interface {
            func cancel(interactionId: String, _ query: GoogleVertexAIContracts7.Interactions.Request.CancelQuery) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GenaiVertexV1Interaction
            func poll(interactionId: String, _ query: GoogleVertexAIContracts7.Interactions.Request.PollQuery) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GenaiVertexV1Interaction
            func stream(
                interactionId: String,
                _ query: GoogleVertexAIContracts7.Interactions.Request.StreamQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GenaiVertexV1InteractionStreamingEvent
        }
    }
}

extension GoogleVertexAIContracts7.Interactions: HTTP.Interface {}

extension GoogleVertexAIContracts7.Interactions.Cancel: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/interactions"
        HTTP.Segment.Value<String>(ending: ":cancel")
        HTTP.Query.form(GoogleVertexAIContracts7.Interactions.Request.CancelQuery.self)
    }
}

extension GoogleVertexAIContracts7.Interactions.Poll: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/interactions"
        HTTP.Segment.Value<String>(ending: ":poll")
        HTTP.Query.form(GoogleVertexAIContracts7.Interactions.Request.PollQuery.self)
    }
}

extension GoogleVertexAIContracts7.Interactions.Stream: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/interactions"
        HTTP.Segment.Value<String>(ending: ":stream")
        HTTP.Query.form(GoogleVertexAIContracts7.Interactions.Request.StreamQuery.self)
    }
}

extension GoogleVertexAIContracts7.Interactions {
    public enum Request {}
}

extension GoogleVertexAIContracts7.Interactions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CancelQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts7.Interactions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct PollQuery: Hashable, Sendable, Form.Coded {
        @Named("lastEventId")
        public var lastEventId: String?
        public var stream: Bool?
        public var fields: String?

        public init(lastEventId: String? = nil, stream: Bool? = nil, fields: String? = nil) {
            self.lastEventId = lastEventId
            self.stream = stream
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts7.Interactions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct StreamQuery: Hashable, Sendable, Form.Coded {
        @Named("lastEventId")
        public var lastEventId: String?
        public var stream: Bool?
        public var fields: String?

        public init(lastEventId: String? = nil, stream: Bool? = nil, fields: String? = nil) {
            self.lastEventId = lastEventId
            self.stream = stream
            self.fields = fields
        }
    }
}
