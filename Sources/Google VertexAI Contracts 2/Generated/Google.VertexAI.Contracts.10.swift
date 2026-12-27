public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GoogleVertexAIContracts2.Projects.Locations.Endpoints.GoogleValue {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Science: Science.Interface, Sendable {
        public protocol Interface {
            var inference: GoogleVertexAIContracts2.Projects.Locations.Endpoints.GoogleValue.Science.Inference { get }
        }
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.Endpoints.GoogleValue.Science: HTTP.Interface {}
