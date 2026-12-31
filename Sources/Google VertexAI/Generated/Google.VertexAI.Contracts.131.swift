public import Coder
public import Google_Protocol_Buffers
public import Google_VertexAI_Calls_1
import Google_VertexAI_Contracts_7
public import Google_VertexAI_Types_2

extension Google.VertexAI.Path.MetadataStore.Artifact {
    public struct Operation: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let metadataStoreId: String
        package let artifactId: String
        package let operationId: String
    }
}

extension Google.VertexAI.Path.MetadataStore.Artifact {
    public func operation(_ operationId: String) -> Google.VertexAI.Path.MetadataStore.Artifact.Operation {
        .init(contract: contract, metadataStoreId: metadataStoreId, artifactId: artifactId, operationId: operationId)
    }
}

extension Google.VertexAI.Path.MetadataStore.Artifact.Operation {
    public func cancel() async throws(Google.VertexAI.Failure) {
        try await self.contract.metadataStores.artifacts.operations.cancel(metadataStoreId: self.metadataStoreId, artifactId: self.artifactId, operationId: self.operationId)
    }

    public func get(fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.metadataStores.artifacts.operations.get(
            metadataStoreId: self.metadataStoreId,
            artifactId: self.artifactId,
            operationId: self.operationId,
            GoogleVertexAIContracts7.MetadataStores.Artifacts.Operations.Request.GetQuery(fields: fields)
        )
    }

    public func delete() async throws(Google.VertexAI.Failure) {
        try await self.contract.metadataStores.artifacts.operations.delete(metadataStoreId: self.metadataStoreId, artifactId: self.artifactId, operationId: self.operationId)
    }

    public func wait(timeout: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil, fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.metadataStores.artifacts.operations.wait(
            metadataStoreId: self.metadataStoreId,
            artifactId: self.artifactId,
            operationId: self.operationId,
            GoogleVertexAIContracts7.MetadataStores.Artifacts.Operations.Request.WaitQuery(timeout: timeout, fields: fields)
        )
    }
}
