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

extension GoogleVertexAIContracts2.Projects.Locations.Endpoints {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Invoke: Invoke.Interface, Sendable {
        public protocol Interface {
            func create(
                projectId: String,
                locationId: String,
                endpointId: String,
                invokeId: String,
                _ query: GoogleVertexAIContracts2.Projects.Locations.Endpoints.Invoke.Request.CreateQuery,
                _ request: HTTP.Body.Media
            ) async throws(Google.VertexAI.Failure) -> [Byte]
        }
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.Endpoints.Invoke: HTTP.Interface {}

extension GoogleVertexAIContracts2.Projects.Locations.Endpoints.Invoke.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "endpoints"
        \.endpointId
        "invoke"
        HTTP.Segments.Reserved<String>()
        HTTP.Query.form(GoogleVertexAIContracts2.Projects.Locations.Endpoints.Invoke.Request.CreateQuery.self)
        HTTP.Body.Media.Coder()
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Octets, Google.VertexAI.Failure.Refusal> {
        .init(HTTP.Reply.Octets(), or: Google.VertexAI.Failure.refusal)
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.Endpoints.Invoke {
    public enum Request {}
}

extension GoogleVertexAIContracts2.Projects.Locations.Endpoints.Invoke.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        @Named("deployedModelId")
        public var deployedModelId: String?

        public init(deployedModelId: String? = nil) {
            self.deployedModelId = deployedModelId
        }
    }
}
