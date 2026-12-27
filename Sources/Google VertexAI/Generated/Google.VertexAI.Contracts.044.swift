public import Google_VertexAI_Calls_1
import Google_VertexAI_Contracts_6
public import Google_VertexAI_Types
public import Google_VertexAI_Types_3

extension Google.VertexAI.Path.Dataset {
    public struct Operations: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let datasetId: String
    }
}

extension Google.VertexAI.Path.Dataset {
    public var operations: Google.VertexAI.Path.Dataset.Operations { .init(contract: contract, datasetId: datasetId) }
}

extension Google.VertexAI.Path.Dataset.Operations {
    public func list(
        filter: String? = nil,
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        returnPartialSuccess: Bool? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningListOperationsResponse {
        try await self.contract.datasets.operations.list(
            datasetId: self.datasetId,
            GoogleVertexAIContracts6.Datasets.Operations.Request.ListQuery(filter: filter, pageSize: pageSize, pageToken: pageToken, returnPartialSuccess: returnPartialSuccess)
        )
    }
}
