public import Coder
public import Google_Protocol_Buffers
public import Google_VertexAI_Calls_1
import Google_VertexAI_Contracts_7
public import Google_VertexAI_Types_2

extension Google.VertexAI.Path.FeatureGroup {
    public struct Operation: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let featureGroupId: String
        package let operationId: String
    }
}

extension Google.VertexAI.Path.FeatureGroup {
    public func operation(_ operationId: String) -> Google.VertexAI.Path.FeatureGroup.Operation { .init(contract: contract, featureGroupId: featureGroupId, operationId: operationId) }
}

extension Google.VertexAI.Path.FeatureGroup.Operation {
    public func get(fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.featureGroups.operations.get(
            featureGroupId: self.featureGroupId,
            operationId: self.operationId,
            GoogleVertexAIContracts7.FeatureGroups.Operations.Request.GetQuery(fields: fields)
        )
    }

    public func delete() async throws(Google.VertexAI.Failure) { try await self.contract.featureGroups.operations.delete(featureGroupId: self.featureGroupId, operationId: self.operationId) }

    public func wait(
        filter: String? = nil,
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        returnPartialSuccess: Bool? = nil,
        fields: String? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningListOperationsResponse {
        try await self.contract.featureGroups.operations.wait(
            featureGroupId: self.featureGroupId,
            operationId: self.operationId,
            GoogleVertexAIContracts7.FeatureGroups.Operations.Request.WaitQuery(filter: filter, pageSize: pageSize, pageToken: pageToken, returnPartialSuccess: returnPartialSuccess, fields: fields)
        )
    }

    public func waitOperationId(
        timeout: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil,
        fields: String? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.featureGroups.operations.waitOperationId(
            featureGroupId: self.featureGroupId,
            operationId: self.operationId,
            GoogleVertexAIContracts7.FeatureGroups.Operations.Request.WaitOperationIdQuery(timeout: timeout, fields: fields)
        )
    }
}
