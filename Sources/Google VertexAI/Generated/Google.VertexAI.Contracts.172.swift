public import Google_VertexAI_Calls_1

extension Google.VertexAI.Path.Publisher {
    public struct Models: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let publisherId: String
    }
}

extension Google.VertexAI.Path.Publisher {
    public var models: Google.VertexAI.Path.Publisher.Models { .init(contract: contract, publisherId: publisherId) }
}
