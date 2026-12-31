public import Coder
public import Google_Protocol_Buffers
public import Google_VertexAI_Calls_1
import Google_VertexAI_Contracts_7
public import Google_VertexAI_Types_2

extension Google.VertexAI.Path.Featurestore.EntityType {
    public struct Operation: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let featurestoreId: String
        package let entityTypeId: String
        package let operationId: String
    }
}

extension Google.VertexAI.Path.Featurestore.EntityType {
    public func operation(_ operationId: String) -> Google.VertexAI.Path.Featurestore.EntityType.Operation {
        .init(contract: contract, featurestoreId: featurestoreId, entityTypeId: entityTypeId, operationId: operationId)
    }
}

extension Google.VertexAI.Path.Featurestore.EntityType.Operation {
    public func cancel() async throws(Google.VertexAI.Failure) {
        try await self.contract.featurestores.entityTypes.operations.cancel(featurestoreId: self.featurestoreId, entityTypeId: self.entityTypeId, operationId: self.operationId)
    }

    public func get(fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.featurestores.entityTypes.operations.get(
            featurestoreId: self.featurestoreId,
            entityTypeId: self.entityTypeId,
            operationId: self.operationId,
            GoogleVertexAIContracts7.Featurestores.EntityTypes.Operations.Request.GetQuery(fields: fields)
        )
    }

    public func delete() async throws(Google.VertexAI.Failure) {
        try await self.contract.featurestores.entityTypes.operations.delete(featurestoreId: self.featurestoreId, entityTypeId: self.entityTypeId, operationId: self.operationId)
    }

    public func wait(timeout: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil, fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.featurestores.entityTypes.operations.wait(
            featurestoreId: self.featurestoreId,
            entityTypeId: self.entityTypeId,
            operationId: self.operationId,
            GoogleVertexAIContracts7.Featurestores.EntityTypes.Operations.Request.WaitQuery(timeout: timeout, fields: fields)
        )
    }
}
