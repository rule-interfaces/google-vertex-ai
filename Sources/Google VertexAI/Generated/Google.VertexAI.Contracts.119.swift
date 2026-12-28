public import Google_VertexAI_Calls_1

extension Google.VertexAI.Path.MetadataStore {
    public struct Artifact: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let metadataStoreId: String
        package let artifactId: String
    }
}

extension Google.VertexAI.Path.MetadataStore {
    public func artifact(_ artifactId: String) -> Google.VertexAI.Path.MetadataStore.Artifact { .init(contract: contract, metadataStoreId: metadataStoreId, artifactId: artifactId) }
}
