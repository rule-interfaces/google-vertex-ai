public import Google_VertexAI_Calls_1

extension Google.VertexAI.Path.Tensorboard.Experiment.Run {
    public struct TimeSeriesStep: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let tensorboardId: String
        package let experimentId: String
        package let runId: String
        package let timeSeriesId: String
    }
}

extension Google.VertexAI.Path.Tensorboard.Experiment.Run {
    public func timeSeries(_ timeSeriesId: String) -> Google.VertexAI.Path.Tensorboard.Experiment.Run.TimeSeriesStep {
        .init(contract: contract, tensorboardId: tensorboardId, experimentId: experimentId, runId: runId, timeSeriesId: timeSeriesId)
    }
}
