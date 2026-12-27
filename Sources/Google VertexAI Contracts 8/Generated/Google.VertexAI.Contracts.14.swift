public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GoogleVertexAIContracts8.ReasoningEngines {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Sessions: Sessions.Interface, Sendable {
        public protocol Interface {
            var operations: GoogleVertexAIContracts8.ReasoningEngines.Sessions.Operations { get }
        }
    }
}

extension GoogleVertexAIContracts8.ReasoningEngines.Sessions: HTTP.Interface {}
