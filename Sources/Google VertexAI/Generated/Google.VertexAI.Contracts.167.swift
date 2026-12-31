public import Coder
public import Google_Protocol_Buffers
public import Google_VertexAI_Calls_1
import Google_VertexAI_Contracts_7
public import Google_VertexAI_Types_2

extension Google.VertexAI.Path.PersistentResource {
    public struct Operation: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let persistentResourceId: String
        package let operationId: String
    }
}

extension Google.VertexAI.Path.PersistentResource {
    public func operation(_ operationId: String) -> Google.VertexAI.Path.PersistentResource.Operation {
        .init(contract: contract, persistentResourceId: persistentResourceId, operationId: operationId)
    }
}

extension Google.VertexAI.Path.PersistentResource.Operation {
    public func cancel() async throws(Google.VertexAI.Failure) {
        try await self.contract.persistentResources.operations.cancel(persistentResourceId: self.persistentResourceId, operationId: self.operationId)
    }

    public func get(fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.persistentResources.operations.get(
            persistentResourceId: self.persistentResourceId,
            operationId: self.operationId,
            GoogleVertexAIContracts7.PersistentResources.Operations.Request.GetQuery(fields: fields)
        )
    }

    public func delete() async throws(Google.VertexAI.Failure) {
        try await self.contract.persistentResources.operations.delete(persistentResourceId: self.persistentResourceId, operationId: self.operationId)
    }

    public func wait(timeout: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil, fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.persistentResources.operations.wait(
            persistentResourceId: self.persistentResourceId,
            operationId: self.operationId,
            GoogleVertexAIContracts7.PersistentResources.Operations.Request.WaitQuery(timeout: timeout, fields: fields)
        )
    }
}
