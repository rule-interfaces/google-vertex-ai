public import Google_VertexAI_Calls_1

extension Google.VertexAI.Path.MetadataStore {
    public struct Executions: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let metadataStoreId: String
    }
}

extension Google.VertexAI.Path.MetadataStore {
    public var executions: Google.VertexAI.Path.MetadataStore.Executions { .init(contract: contract, metadataStoreId: metadataStoreId) }
}
