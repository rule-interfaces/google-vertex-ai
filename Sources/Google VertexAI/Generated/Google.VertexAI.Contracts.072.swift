public import Google_VertexAI_Calls_1
import Google_VertexAI_Contracts_6

extension Google.VertexAI.Path.Dataset.SavedQuery {
    public struct Operations: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let datasetId: String
        package let savedQueryId: String
    }
}

extension Google.VertexAI.Path.Dataset.SavedQuery {
    public var operations: Google.VertexAI.Path.Dataset.SavedQuery.Operations { .init(contract: contract, datasetId: datasetId, savedQueryId: savedQueryId) }
}

extension Google.VertexAI.Path.Dataset.SavedQuery.Operations {
    public func list(
        filter: String? = nil,
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        returnPartialSuccess: Bool? = nil,
        fields: String? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningListOperationsResponse {
        try await self.contract.datasets.savedQueries.operations.list(
            datasetId: self.datasetId,
            savedQueryId: self.savedQueryId,
            GoogleVertexAIContracts6.Datasets.SavedQueries.Operations.Request.ListQuery(
                filter: filter,
                pageSize: pageSize,
                pageToken: pageToken,
                returnPartialSuccess: returnPartialSuccess,
                fields: fields
            )
        )
    }
}
