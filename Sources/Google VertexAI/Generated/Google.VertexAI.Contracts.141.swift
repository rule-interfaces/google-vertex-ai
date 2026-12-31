public import Coder
public import Google_Protocol_Buffers
public import Google_VertexAI_Calls_1
import Google_VertexAI_Contracts_7
public import Google_VertexAI_Types_2

extension Google.VertexAI.Path.MigratableResource {
    public struct Operation: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let migratableResourceId: String
        package let operationId: String
    }
}

extension Google.VertexAI.Path.MigratableResource {
    public func operation(_ operationId: String) -> Google.VertexAI.Path.MigratableResource.Operation {
        .init(contract: contract, migratableResourceId: migratableResourceId, operationId: operationId)
    }
}

extension Google.VertexAI.Path.MigratableResource.Operation {
    public func cancel() async throws(Google.VertexAI.Failure) {
        try await self.contract.migratableResources.operations.cancel(migratableResourceId: self.migratableResourceId, operationId: self.operationId)
    }

    public func get(fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.migratableResources.operations.get(
            migratableResourceId: self.migratableResourceId,
            operationId: self.operationId,
            GoogleVertexAIContracts7.MigratableResources.Operations.Request.GetQuery(fields: fields)
        )
    }

    public func delete() async throws(Google.VertexAI.Failure) {
        try await self.contract.migratableResources.operations.delete(migratableResourceId: self.migratableResourceId, operationId: self.operationId)
    }

    public func wait(timeout: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil, fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.migratableResources.operations.wait(
            migratableResourceId: self.migratableResourceId,
            operationId: self.operationId,
            GoogleVertexAIContracts7.MigratableResources.Operations.Request.WaitQuery(timeout: timeout, fields: fields)
        )
    }
}
