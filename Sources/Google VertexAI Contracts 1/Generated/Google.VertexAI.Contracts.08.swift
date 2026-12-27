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

extension GoogleVertexAIContracts1.Projects.Locations.Publishers.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Responses: Responses.Interface, Sendable {
        public protocol Interface {
            var compact: GoogleVertexAIContracts1.Projects.Locations.Publishers.V1.Responses.Compact { get }
            func create(
                projectId: String,
                locationId: String,
                publisherId: String,
                _ query: GoogleVertexAIContracts1.Projects.Locations.Publishers.V1.Responses.Request.CreateQuery,
                _ request: HTTP.Body.Media
            ) async throws(Google.VertexAI.Failure) -> [Byte]
            func get(projectId: String, locationId: String, publisherId: String, responseId: String) async throws(Google.VertexAI.Failure) -> [Byte]
            func delete(projectId: String, locationId: String, publisherId: String, responseId: String) async throws(Google.VertexAI.Failure) -> [Byte]
        }
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.Publishers.V1.Responses: HTTP.Interface {}

extension GoogleVertexAIContracts1.Projects.Locations.Publishers.V1.Responses.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "publishers"
        \.publisherId
        "v1/responses"
        HTTP.Query.form(GoogleVertexAIContracts1.Projects.Locations.Publishers.V1.Responses.Request.CreateQuery.self)
        HTTP.Body.Media.Coder()
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Octets, Google.VertexAI.Failure.Refusal> {
        .init(HTTP.Reply.Octets(), or: Google.VertexAI.Failure.refusal)
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.Publishers.V1.Responses.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "publishers"
        \.publisherId
        "v1/responses"
        \.responseId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Octets, Google.VertexAI.Failure.Refusal> {
        .init(HTTP.Reply.Octets(), or: Google.VertexAI.Failure.refusal)
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.Publishers.V1.Responses.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "publishers"
        \.publisherId
        "v1/responses"
        \.responseId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Octets, Google.VertexAI.Failure.Refusal> {
        .init(HTTP.Reply.Octets(), or: Google.VertexAI.Failure.refusal)
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.Publishers.V1.Responses {
    public enum Request {}
}

extension GoogleVertexAIContracts1.Projects.Locations.Publishers.V1.Responses.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        @Named("deployedModelId")
        public var deployedModelId: String?

        public init(deployedModelId: String? = nil) {
            self.deployedModelId = deployedModelId
        }
    }
}
