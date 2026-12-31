public import Google_VertexAI_Calls_1

extension Google.VertexAI.Path.Tensorboard {
    public struct Experiments: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let tensorboardId: String
    }
}

extension Google.VertexAI.Path.Tensorboard {
    public var experiments: Google.VertexAI.Path.Tensorboard.Experiments { .init(contract: contract, tensorboardId: tensorboardId) }
}
