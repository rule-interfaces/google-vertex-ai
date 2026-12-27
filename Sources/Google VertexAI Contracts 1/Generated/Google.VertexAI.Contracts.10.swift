public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GoogleVertexAIContracts1.Projects.Locations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Publishers: Publishers.Interface, Sendable {
        public protocol Interface {
            var files: GoogleVertexAIContracts1.Projects.Locations.Publishers.Files { get }
            var models: GoogleVertexAIContracts1.Projects.Locations.Publishers.Models { get }
            var v1: GoogleVertexAIContracts1.Projects.Locations.Publishers.V1 { get }
        }
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.Publishers: HTTP.Interface {}
