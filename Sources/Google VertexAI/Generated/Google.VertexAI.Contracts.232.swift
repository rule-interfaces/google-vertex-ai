public import Google_VertexAI_Calls_1

extension Google.VertexAI.Path.Tensorboard.Experiment.Run {
    public struct TimeSeries: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let tensorboardId: String
        package let experimentId: String
        package let runId: String
    }
}

extension Google.VertexAI.Path.Tensorboard.Experiment.Run {
    public var timeSeries: Google.VertexAI.Path.Tensorboard.Experiment.Run.TimeSeries { .init(contract: contract, tensorboardId: tensorboardId, experimentId: experimentId, runId: runId) }
}
