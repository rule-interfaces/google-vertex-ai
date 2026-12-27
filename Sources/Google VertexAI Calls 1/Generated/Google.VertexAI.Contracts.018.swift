public import Google_VertexAI_Types

extension Google.VertexAI.Path {
    public struct RagEngineConfig: Sendable {
        package let contract: GoogleVertexAIContracts.API
    }
}

extension Google.VertexAI.Path {
    public var ragEngineConfig: Google.VertexAI.Path.RagEngineConfig { .init(contract: contract) }
}
