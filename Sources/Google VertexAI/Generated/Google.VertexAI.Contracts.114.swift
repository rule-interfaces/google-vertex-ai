public import Google_VertexAI_Calls_1

extension Google.VertexAI.Path {
    public struct MetadataStore: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let metadataStoreId: String
    }
}

extension Google.VertexAI.Path {
    public func metadataStore(_ metadataStoreId: String) -> Google.VertexAI.Path.MetadataStore { .init(contract: contract, metadataStoreId: metadataStoreId) }
}
