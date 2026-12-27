public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GoogleVertexAIContracts2.Projects.Locations.Endpoints {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct DeployedModels: DeployedModels.Interface, Sendable {
        public protocol Interface {
            var invoke: GoogleVertexAIContracts2.Projects.Locations.Endpoints.DeployedModels.Invoke { get }
        }
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.Endpoints.DeployedModels: HTTP.Interface {}
