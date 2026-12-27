public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GoogleVertexAIContracts2.Projects.Locations.Endpoints {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct GoogleValue: GoogleValue.Interface, Sendable {
        public protocol Interface {
            var science: GoogleVertexAIContracts2.Projects.Locations.Endpoints.GoogleValue.Science { get }
        }
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.Endpoints.GoogleValue: HTTP.Interface {}
