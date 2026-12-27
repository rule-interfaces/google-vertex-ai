public import Byte
public import Google_VertexAI_Types
public import HTTP
public import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface

extension GoogleVertexAIContracts2.Projects.Locations.Endpoints.Chat {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Completions: Completions.Interface, Sendable {
        public protocol Interface {
            func create(projectId: String, locationId: String, endpointId: String, _ request: HTTP.Body.Media) async throws(Google.VertexAI.Failure) -> [Byte]
        }
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.Endpoints.Chat.Completions: HTTP.Interface {}

extension GoogleVertexAIContracts2.Projects.Locations.Endpoints.Chat.Completions.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "endpoints"
        \.endpointId
        "chat/completions"
        HTTP.Body.Media.Coder()
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Octets, Google.VertexAI.Failure.Refusal> {
        .init(HTTP.Reply.Octets(), or: Google.VertexAI.Failure.refusal)
    }
}
