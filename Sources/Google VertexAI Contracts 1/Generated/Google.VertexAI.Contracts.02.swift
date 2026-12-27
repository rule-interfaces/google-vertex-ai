public import Google_VertexAI_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON

extension GoogleVertexAIContracts1.Projects.Locations.Publishers.Files {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Content: Content.Interface, Sendable {
        public protocol Interface {
            var download: GoogleVertexAIContracts1.Projects.Locations.Publishers.Files.Content.Download { get }
            func get(projectId: String, locationId: String, publisherId: String, fileId: String) async throws(Google.VertexAI.Failure) -> JSON
        }
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.Publishers.Files.Content: HTTP.Interface {}

extension GoogleVertexAIContracts1.Projects.Locations.Publishers.Files.Content.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "publishers"
        \.publisherId
        "files"
        \.fileId
        "content"
    }
}
