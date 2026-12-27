public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GoogleVertexAIContracts6 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CustomJobs: CustomJobs.Interface, Sendable {
        public protocol Interface {
            var operations: GoogleVertexAIContracts6.CustomJobs.Operations { get }
        }
    }
}

extension GoogleVertexAIContracts6.CustomJobs: HTTP.Interface {}
