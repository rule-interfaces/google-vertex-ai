public import Google_VertexAI_Calls_1

extension Google.VertexAI.Path.MetadataStore {
    public struct Contexts: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let metadataStoreId: String
    }
}

extension Google.VertexAI.Path.MetadataStore {
    public var contexts: Google.VertexAI.Path.MetadataStore.Contexts { .init(contract: contract, metadataStoreId: metadataStoreId) }
}
