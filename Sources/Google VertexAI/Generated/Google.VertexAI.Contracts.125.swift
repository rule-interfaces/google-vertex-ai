public import Google_VertexAI_Calls_1

extension Google.VertexAI.Path.MetadataStore {
    public struct Artifacts: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let metadataStoreId: String
    }
}

extension Google.VertexAI.Path.MetadataStore {
    public var artifacts: Google.VertexAI.Path.MetadataStore.Artifacts { .init(contract: contract, metadataStoreId: metadataStoreId) }
}
