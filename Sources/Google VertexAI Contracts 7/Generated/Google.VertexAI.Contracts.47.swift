public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GoogleVertexAIContracts7 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct NotebookRuntimes: NotebookRuntimes.Interface, Sendable {
        public protocol Interface {
            var operations: GoogleVertexAIContracts7.NotebookRuntimes.Operations { get }
        }
    }
}

extension GoogleVertexAIContracts7.NotebookRuntimes: HTTP.Interface {}
