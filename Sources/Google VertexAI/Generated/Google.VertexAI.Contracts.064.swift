public import Google_VertexAI_Calls_1
import Google_VertexAI_Contracts_6

extension Google.VertexAI.Path.Dataset.DataItem {
    public struct Operations: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let datasetId: String
        package let dataItemId: String
    }
}

extension Google.VertexAI.Path.Dataset.DataItem {
    public var operations: Google.VertexAI.Path.Dataset.DataItem.Operations { .init(contract: contract, datasetId: datasetId, dataItemId: dataItemId) }
}

extension Google.VertexAI.Path.Dataset.DataItem.Operations {
    public func list(
        filter: String? = nil,
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        returnPartialSuccess: Bool? = nil,
        fields: String? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningListOperationsResponse {
        try await self.contract.datasets.dataItems.operations.list(
            datasetId: self.datasetId,
            dataItemId: self.dataItemId,
            GoogleVertexAIContracts6.Datasets.DataItems.Operations.Request.ListQuery(
                filter: filter,
                pageSize: pageSize,
                pageToken: pageToken,
                returnPartialSuccess: returnPartialSuccess,
                fields: fields
            )
        )
    }
}
