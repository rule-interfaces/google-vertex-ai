public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GoogleVertexAIContracts8.Tensorboards {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Experiments: Experiments.Interface, Sendable {
        public protocol Interface {
            var operations: GoogleVertexAIContracts8.Tensorboards.Experiments.Operations { get }
            var runs: GoogleVertexAIContracts8.Tensorboards.Experiments.Runs { get }
        }
    }
}

extension GoogleVertexAIContracts8.Tensorboards.Experiments: HTTP.Interface {}
