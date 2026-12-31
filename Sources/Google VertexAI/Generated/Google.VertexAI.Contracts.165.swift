public import Google_VertexAI_Calls_1

extension Google.VertexAI.Path {
    public struct PersistentResource: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let persistentResourceId: String
    }
}

extension Google.VertexAI.Path {
    public func persistentResource(_ persistentResourceId: String) -> Google.VertexAI.Path.PersistentResource { .init(contract: contract, persistentResourceId: persistentResourceId) }
}
