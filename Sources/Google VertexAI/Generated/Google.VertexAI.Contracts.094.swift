public import Coder
public import Google_Protocol_Buffers
public import Google_VertexAI_Calls_1
import Google_VertexAI_Contracts_7
public import Google_VertexAI_Types_2

extension Google.VertexAI.Path.FeatureOnlineStore.FeatureView {
    public struct Operation: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let featureOnlineStoreId: String
        package let featureViewId: String
        package let operationId: String
    }
}

extension Google.VertexAI.Path.FeatureOnlineStore.FeatureView {
    public func operation(_ operationId: String) -> Google.VertexAI.Path.FeatureOnlineStore.FeatureView.Operation {
        .init(contract: contract, featureOnlineStoreId: featureOnlineStoreId, featureViewId: featureViewId, operationId: operationId)
    }
}

extension Google.VertexAI.Path.FeatureOnlineStore.FeatureView.Operation {
    public func get(fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.featureOnlineStores.featureViews.operations.get(
            featureOnlineStoreId: self.featureOnlineStoreId,
            featureViewId: self.featureViewId,
            operationId: self.operationId,
            GoogleVertexAIContracts7.FeatureOnlineStores.FeatureViews.Operations.Request.GetQuery(fields: fields)
        )
    }

    public func delete() async throws(Google.VertexAI.Failure) {
        try await self.contract.featureOnlineStores.featureViews.operations.delete(featureOnlineStoreId: self.featureOnlineStoreId, featureViewId: self.featureViewId, operationId: self.operationId)
    }

    public func wait(
        filter: String? = nil,
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        returnPartialSuccess: Bool? = nil,
        fields: String? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningListOperationsResponse {
        try await self.contract.featureOnlineStores.featureViews.operations.wait(
            featureOnlineStoreId: self.featureOnlineStoreId,
            featureViewId: self.featureViewId,
            operationId: self.operationId,
            GoogleVertexAIContracts7.FeatureOnlineStores.FeatureViews.Operations.Request.WaitQuery(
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
        try await self.contract.featureOnlineStores.featureViews.operations.waitOperationId(
            featureOnlineStoreId: self.featureOnlineStoreId,
            featureViewId: self.featureViewId,
            operationId: self.operationId,
            GoogleVertexAIContracts7.FeatureOnlineStores.FeatureViews.Operations.Request.WaitOperationIdQuery(timeout: timeout, fields: fields)
        )
    }
}
