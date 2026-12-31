public import Google_VertexAI_Calls_1
import Google_VertexAI_Contracts_7

extension Google.VertexAI.Path.MetadataStore.Artifact {
    public struct Operations: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let metadataStoreId: String
        package let artifactId: String
    }
}

extension Google.VertexAI.Path.MetadataStore.Artifact {
    public var operations: Google.VertexAI.Path.MetadataStore.Artifact.Operations { .init(contract: contract, metadataStoreId: metadataStoreId, artifactId: artifactId) }
}

extension Google.VertexAI.Path.MetadataStore.Artifact.Operations {
    public func list(
        filter: String? = nil,
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        returnPartialSuccess: Bool? = nil,
        fields: String? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningListOperationsResponse {
        try await self.contract.metadataStores.artifacts.operations.list(
            metadataStoreId: self.metadataStoreId,
            artifactId: self.artifactId,
            GoogleVertexAIContracts7.MetadataStores.Artifacts.Operations.Request.ListQuery(
                filter: filter,
                pageSize: pageSize,
                pageToken: pageToken,
                returnPartialSuccess: returnPartialSuccess,
                fields: fields
            )
        )
    }
}
