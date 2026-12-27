public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GoogleVertexAIContracts7 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct RagCorpora: RagCorpora.Interface, Sendable {
        public protocol Interface {
            var operations: GoogleVertexAIContracts7.RagCorpora.Operations { get }
            var ragFiles: GoogleVertexAIContracts7.RagCorpora.RagFiles { get }
        }
    }
}

extension GoogleVertexAIContracts7.RagCorpora: HTTP.Interface {}
