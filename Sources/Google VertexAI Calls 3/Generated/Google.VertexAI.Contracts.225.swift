public import Google_VertexAI_Calls_1

extension Google.VertexAI.Path.Tensorboard.Experiment {
    public struct Runs: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let tensorboardId: String
        package let experimentId: String
    }
}

extension Google.VertexAI.Path.Tensorboard.Experiment {
    public var runs: Google.VertexAI.Path.Tensorboard.Experiment.Runs { .init(contract: contract, tensorboardId: tensorboardId, experimentId: experimentId) }
}
