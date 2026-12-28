public import Google_VertexAI_Calls_1

extension Google.VertexAI.Path.Tensorboard.Experiment {
    public struct Run: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let tensorboardId: String
        package let experimentId: String
        package let runId: String
    }
}

extension Google.VertexAI.Path.Tensorboard.Experiment {
    public func run(_ runId: String) -> Google.VertexAI.Path.Tensorboard.Experiment.Run { .init(contract: contract, tensorboardId: tensorboardId, experimentId: experimentId, runId: runId) }
}
