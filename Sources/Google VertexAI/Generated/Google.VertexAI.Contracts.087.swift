public import Coder
public import Google_Protocol_Buffers
public import Google_VertexAI_Calls_1
import Google_VertexAI_Contracts_7
public import Google_VertexAI_Types_2

extension Google.VertexAI.Path.FeatureGroup.Feature {
    public struct Operation: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let featureGroupId: String
        package let featureId: String
        package let operationId: String
    }
}

extension Google.VertexAI.Path.FeatureGroup.Feature {
    public func operation(_ operationId: String) -> Google.VertexAI.Path.FeatureGroup.Feature.Operation {
        .init(contract: contract, featureGroupId: featureGroupId, featureId: featureId, operationId: operationId)
    }
}

extension Google.VertexAI.Path.FeatureGroup.Feature.Operation {
    public func get(fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.featureGroups.features.operations.get(
            featureGroupId: self.featureGroupId,
            featureId: self.featureId,
            operationId: self.operationId,
            GoogleVertexAIContracts7.FeatureGroups.Features.Operations.Request.GetQuery(fields: fields)
        )
    }

    public func delete() async throws(Google.VertexAI.Failure) {
        try await self.contract.featureGroups.features.operations.delete(featureGroupId: self.featureGroupId, featureId: self.featureId, operationId: self.operationId)
    }

    public func wait(
        filter: String? = nil,
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        returnPartialSuccess: Bool? = nil,
        fields: String? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningListOperationsResponse {
        try await self.contract.featureGroups.features.operations.wait(
            featureGroupId: self.featureGroupId,
            featureId: self.featureId,
            operationId: self.operationId,
            GoogleVertexAIContracts7.FeatureGroups.Features.Operations.Request.WaitQuery(
                filter: filter,
                pageSize: pageSize,
                pageToken: pageToken,
                returnPartialSuccess: returnPartialSuccess,
                fields: fields
            )
        )
    }

    public func waitOperationId(
        timeout: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil,
        fields: String? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.featureGroups.features.operations.waitOperationId(
            featureGroupId: self.featureGroupId,
            featureId: self.featureId,
            operationId: self.operationId,
            GoogleVertexAIContracts7.FeatureGroups.Features.Operations.Request.WaitOperationIdQuery(timeout: timeout, fields: fields)
        )
    }
}
