public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GoogleVertexAIContracts6 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct DeploymentResourcePools: DeploymentResourcePools.Interface, Sendable {
        public protocol Interface {
            var operations: GoogleVertexAIContracts6.DeploymentResourcePools.Operations { get }
        }
    }
}

extension GoogleVertexAIContracts6.DeploymentResourcePools: HTTP.Interface {}
