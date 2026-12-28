public import Google_VertexAI_Calls_1

extension Google.VertexAI.Path.MetadataStore {
    public struct Execution: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let metadataStoreId: String
        package let executionId: String
    }
}

extension Google.VertexAI.Path.MetadataStore {
    public func execution(_ executionId: String) -> Google.VertexAI.Path.MetadataStore.Execution { .init(contract: contract, metadataStoreId: metadataStoreId, executionId: executionId) }
}
