public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GoogleVertexAIContracts8.Tensorboards.Experiments {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Runs: Runs.Interface, Sendable {
        public protocol Interface {
            var operations: GoogleVertexAIContracts8.Tensorboards.Experiments.Runs.Operations { get }
            var timeSeries: GoogleVertexAIContracts8.Tensorboards.Experiments.Runs.TimeSeries { get }
        }
    }
}

extension GoogleVertexAIContracts8.Tensorboards.Experiments.Runs: HTTP.Interface {}
