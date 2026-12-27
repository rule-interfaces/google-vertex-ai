public import Google_VertexAI_Calls_1

extension Google.VertexAI.Path.Endpoint {
    public struct Chat: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let endpointId: String
    }
}

extension Google.VertexAI.Path.Endpoint {
    public var chat: Google.VertexAI.Path.Endpoint.Chat { .init(contract: contract, endpointId: endpointId) }
}
