public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GoogleVertexAIContracts2.Projects.Locations.Endpoints {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Openapi: Openapi.Interface, Sendable {
        public protocol Interface {
            var completions: GoogleVertexAIContracts2.Projects.Locations.Endpoints.Openapi.Completions { get }
            var embeddings: GoogleVertexAIContracts2.Projects.Locations.Endpoints.Openapi.Embeddings { get }
            var responses: GoogleVertexAIContracts2.Projects.Locations.Endpoints.Openapi.Responses { get }
        }
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.Endpoints.Openapi: HTTP.Interface {}
