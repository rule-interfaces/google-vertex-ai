public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GoogleVertexAIContracts7 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ModelDeploymentMonitoringJobs: ModelDeploymentMonitoringJobs.Interface, Sendable {
        public protocol Interface {
            var operations: GoogleVertexAIContracts7.ModelDeploymentMonitoringJobs.Operations { get }
        }
    }
}

extension GoogleVertexAIContracts7.ModelDeploymentMonitoringJobs: HTTP.Interface {}
