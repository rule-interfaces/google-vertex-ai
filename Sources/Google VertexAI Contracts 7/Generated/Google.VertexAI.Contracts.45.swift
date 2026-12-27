public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GoogleVertexAIContracts7 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct NotebookRuntimeTemplates: NotebookRuntimeTemplates.Interface, Sendable {
        public protocol Interface {
            var operations: GoogleVertexAIContracts7.NotebookRuntimeTemplates.Operations { get }
        }
    }
}

extension GoogleVertexAIContracts7.NotebookRuntimeTemplates: HTTP.Interface {}
