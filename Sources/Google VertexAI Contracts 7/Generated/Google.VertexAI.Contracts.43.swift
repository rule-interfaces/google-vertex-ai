public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GoogleVertexAIContracts7 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct NotebookExecutionJobs: NotebookExecutionJobs.Interface, Sendable {
        public protocol Interface {
            var operations: GoogleVertexAIContracts7.NotebookExecutionJobs.Operations { get }
        }
    }
}

extension GoogleVertexAIContracts7.NotebookExecutionJobs: HTTP.Interface {}
