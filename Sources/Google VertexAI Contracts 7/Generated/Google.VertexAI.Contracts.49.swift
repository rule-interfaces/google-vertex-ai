public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GoogleVertexAIContracts7 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct OnlineEvaluators: OnlineEvaluators.Interface, Sendable {
        public protocol Interface {
            var operations: GoogleVertexAIContracts7.OnlineEvaluators.Operations { get }
        }
    }
}

extension GoogleVertexAIContracts7.OnlineEvaluators: HTTP.Interface {}
