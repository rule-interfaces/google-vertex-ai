public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GoogleVertexAIContracts7.RagCorpora {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct RagFiles: RagFiles.Interface, Sendable {
        public protocol Interface {
            var operations: GoogleVertexAIContracts7.RagCorpora.RagFiles.Operations { get }
        }
    }
}

extension GoogleVertexAIContracts7.RagCorpora.RagFiles: HTTP.Interface {}
