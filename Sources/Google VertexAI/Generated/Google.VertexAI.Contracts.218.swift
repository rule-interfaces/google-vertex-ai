public import Google_VertexAI_Calls_1

extension Google.VertexAI.Path {
    public struct Tensorboard: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let tensorboardId: String
    }
}

extension Google.VertexAI.Path {
    public func tensorboard(_ tensorboardId: String) -> Google.VertexAI.Path.Tensorboard { .init(contract: contract, tensorboardId: tensorboardId) }
}
