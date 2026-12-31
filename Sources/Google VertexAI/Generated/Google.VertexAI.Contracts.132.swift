public import Google_VertexAI_Calls_1

extension Google.VertexAI.Path.MetadataStore {
    public struct Context: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let metadataStoreId: String
        package let contextId: String
    }
}

extension Google.VertexAI.Path.MetadataStore {
    public func context(_ contextId: String) -> Google.VertexAI.Path.MetadataStore.Context { .init(contract: contract, metadataStoreId: metadataStoreId, contextId: contextId) }
}
