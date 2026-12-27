public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GoogleVertexAIContracts6.Projects.Locations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TaskStores: TaskStores.Interface, Sendable {
        public protocol Interface {
            var operations: GoogleVertexAIContracts6.Projects.Locations.TaskStores.Operations { get }
        }
    }
}

extension GoogleVertexAIContracts6.Projects.Locations.TaskStores: HTTP.Interface {}
