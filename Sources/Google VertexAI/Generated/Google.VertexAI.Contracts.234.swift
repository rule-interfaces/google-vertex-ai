public import Google_VertexAI_Calls_1

extension Google.VertexAI.Path.Tensorboard {
    public struct Experiment: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let tensorboardId: String
        package let experimentId: String
    }
}

extension Google.VertexAI.Path.Tensorboard {
    public func experiment(_ experimentId: String) -> Google.VertexAI.Path.Tensorboard.Experiment { .init(contract: contract, tensorboardId: tensorboardId, experimentId: experimentId) }
}
