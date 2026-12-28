public import Google_VertexAI_Calls_1

extension Google.VertexAI.Path {
    public struct IndexEndpoint: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let indexEndpointId: String
    }
}

extension Google.VertexAI.Path {
    public func indexEndpoint(_ indexEndpointId: String) -> Google.VertexAI.Path.IndexEndpoint { .init(contract: contract, indexEndpointId: indexEndpointId) }
}
