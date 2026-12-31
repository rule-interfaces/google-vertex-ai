public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GoogleVertexAIContracts8.Tensorboards.Experiments.Runs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TimeSeries: TimeSeries.Interface, Sendable {
        public protocol Interface {
            var operations: GoogleVertexAIContracts8.Tensorboards.Experiments.Runs.TimeSeries.Operations { get }
        }
    }
}

extension GoogleVertexAIContracts8.Tensorboards.Experiments.Runs.TimeSeries: HTTP.Interface {}
