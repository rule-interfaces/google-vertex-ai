public import Coder
public import Google_Protocol_Buffers
public import Google_VertexAI_Calls_1
import Google_VertexAI_Contracts_7
public import Google_VertexAI_Types_2

extension Google.VertexAI.Path.MetadataStore.Context {
    public struct Operation: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let metadataStoreId: String
        package let contextId: String
        package let operationId: String
    }
}

extension Google.VertexAI.Path.MetadataStore.Context {
    public func operation(_ operationId: String) -> Google.VertexAI.Path.MetadataStore.Context.Operation {
        .init(contract: contract, metadataStoreId: metadataStoreId, contextId: contextId, operationId: operationId)
    }
}

extension Google.VertexAI.Path.MetadataStore.Context.Operation {
    public func cancel() async throws(Google.VertexAI.Failure) {
        try await self.contract.metadataStores.contexts.operations.cancel(metadataStoreId: self.metadataStoreId, contextId: self.contextId, operationId: self.operationId)
    }

    public func get(fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.metadataStores.contexts.operations.get(
            metadataStoreId: self.metadataStoreId,
            contextId: self.contextId,
            operationId: self.operationId,
            GoogleVertexAIContracts7.MetadataStores.Contexts.Operations.Request.GetQuery(fields: fields)
        )
    }

    public func delete() async throws(Google.VertexAI.Failure) {
        try await self.contract.metadataStores.contexts.operations.delete(metadataStoreId: self.metadataStoreId, contextId: self.contextId, operationId: self.operationId)
    }

    public func wait(timeout: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil, fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.metadataStores.contexts.operations.wait(
            metadataStoreId: self.metadataStoreId,
            contextId: self.contextId,
            operationId: self.operationId,
            GoogleVertexAIContracts7.MetadataStores.Contexts.Operations.Request.WaitQuery(timeout: timeout, fields: fields)
        )
    }
}
