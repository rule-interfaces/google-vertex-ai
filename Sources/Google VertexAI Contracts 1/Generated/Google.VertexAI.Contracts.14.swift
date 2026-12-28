public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GoogleVertexAIContracts1.Projects.Locations.Publishers {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V1: V1.Interface, Sendable {
        public protocol Interface {
            var decisions: GoogleVertexAIContracts1.Projects.Locations.Publishers.V1.Decisions { get }
            var responses: GoogleVertexAIContracts1.Projects.Locations.Publishers.V1.Responses { get }
        }
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.Publishers.V1: HTTP.Interface {}
