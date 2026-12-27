public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GoogleVertexAIContracts8.Studies {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Trials: Trials.Interface, Sendable {
        public protocol Interface {
            var operations: GoogleVertexAIContracts8.Studies.Trials.Operations { get }
        }
    }
}

extension GoogleVertexAIContracts8.Studies.Trials: HTTP.Interface {}
