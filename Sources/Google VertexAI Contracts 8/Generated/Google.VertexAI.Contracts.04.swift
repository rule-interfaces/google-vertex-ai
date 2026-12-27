public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GoogleVertexAIContracts8.ReasoningEngines {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Memories: Memories.Interface, Sendable {
        public protocol Interface {
            var operations: GoogleVertexAIContracts8.ReasoningEngines.Memories.Operations { get }
        }
    }
}

extension GoogleVertexAIContracts8.ReasoningEngines.Memories: HTTP.Interface {}
