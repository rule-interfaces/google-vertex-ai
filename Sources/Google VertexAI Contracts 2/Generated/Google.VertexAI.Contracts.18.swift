public import Byte
public import Google_VertexAI_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface

extension GoogleVertexAIContracts2.Projects.Locations.Endpoints {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Responses: Responses.Interface, Sendable {
        public protocol Interface {
            func get(projectId: String, locationId: String, endpointId: String, responseId: String) async throws(Google.VertexAI.Failure) -> [Byte]
            func delete(projectId: String, locationId: String, endpointId: String, responseId: String) async throws(Google.VertexAI.Failure) -> [Byte]
        }
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.Endpoints.Responses: HTTP.Interface {}

extension GoogleVertexAIContracts2.Projects.Locations.Endpoints.Responses.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "endpoints"
        \.endpointId
        "responses"
        \.responseId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Octets, Google.VertexAI.Failure.Refusal> {
        .init(HTTP.Reply.Octets(), or: Google.VertexAI.Failure.refusal)
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.Endpoints.Responses.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "endpoints"
        \.endpointId
        "responses"
        \.responseId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Octets, Google.VertexAI.Failure.Refusal> {
        .init(HTTP.Reply.Octets(), or: Google.VertexAI.Failure.refusal)
    }
}
