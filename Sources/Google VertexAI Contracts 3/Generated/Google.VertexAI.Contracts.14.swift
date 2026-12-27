public import Byte
import Coder_Macros
public import Form
public import Form_Macros
public import Google_VertexAI_Types
public import HTTP
public import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface

extension GoogleVertexAIContracts3.Projects.Locations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct InteractionsHttp: InteractionsHttp.Interface, Sendable {
        public protocol Interface {
            func cancel(projectId: String, locationId: String, interactionsHttpId: String) async throws(Google.VertexAI.Failure) -> [Byte]
            func create(projectId: String, locationId: String, _ request: HTTP.Body.Media) async throws(Google.VertexAI.Failure) -> [Byte]
            func get(
                projectId: String,
                locationId: String,
                interactionsHttpId: String,
                _ query: GoogleVertexAIContracts3.Projects.Locations.InteractionsHttp.Request.GetQuery
            ) async throws(Google.VertexAI.Failure) -> [Byte]
        }
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.InteractionsHttp: HTTP.Interface {}

extension GoogleVertexAIContracts3.Projects.Locations.InteractionsHttp.Cancel: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "interactionsHttp"
        \.interactionsHttpId
        "cancel"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Octets, Google.VertexAI.Failure.Refusal> {
        .init(HTTP.Reply.Octets(), or: Google.VertexAI.Failure.refusal)
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.InteractionsHttp.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "interactionsHttp"
        HTTP.Body.Media.Coder()
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Octets, Google.VertexAI.Failure.Refusal> {
        .init(HTTP.Reply.Octets(), or: Google.VertexAI.Failure.refusal)
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.InteractionsHttp.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "interactionsHttp"
        \.interactionsHttpId
        HTTP.Query.form(GoogleVertexAIContracts3.Projects.Locations.InteractionsHttp.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Octets, Google.VertexAI.Failure.Refusal> {
        .init(HTTP.Reply.Octets(), or: Google.VertexAI.Failure.refusal)
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.InteractionsHttp {
    public enum Request {}
}

extension GoogleVertexAIContracts3.Projects.Locations.InteractionsHttp.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("lastEventId")
        public var lastEventId: String?
        public var stream: Bool?

        public init(lastEventId: String? = nil, stream: Bool? = nil) {
            self.lastEventId = lastEventId
            self.stream = stream
        }
    }
}
