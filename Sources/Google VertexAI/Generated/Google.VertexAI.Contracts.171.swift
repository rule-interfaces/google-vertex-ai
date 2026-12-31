public import Google_VertexAI_Calls_1

extension Google.VertexAI.Path {
    public struct Publisher: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let publisherId: String
    }
}

extension Google.VertexAI.Path {
    public func publisher(_ publisherId: String) -> Google.VertexAI.Path.Publisher { .init(contract: contract, publisherId: publisherId) }
}
