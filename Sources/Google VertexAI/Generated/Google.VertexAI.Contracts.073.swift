public import Coder
public import Google_Protocol_Buffers
public import Google_VertexAI_Calls_1
import Google_VertexAI_Contracts_6
public import Google_VertexAI_Types_2

extension Google.VertexAI.Path.Dataset.SavedQuery {
    public struct Operation: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let datasetId: String
        package let savedQueryId: String
        package let operationId: String
    }
}

extension Google.VertexAI.Path.Dataset.SavedQuery {
    public func operation(_ operationId: String) -> Google.VertexAI.Path.Dataset.SavedQuery.Operation {
        .init(contract: contract, datasetId: datasetId, savedQueryId: savedQueryId, operationId: operationId)
    }
}

extension Google.VertexAI.Path.Dataset.SavedQuery.Operation {
    public func cancel() async throws(Google.VertexAI.Failure) {
        try await self.contract.datasets.savedQueries.operations.cancel(datasetId: self.datasetId, savedQueryId: self.savedQueryId, operationId: self.operationId)
    }

    public func get(fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.datasets.savedQueries.operations.get(
            datasetId: self.datasetId,
            savedQueryId: self.savedQueryId,
            operationId: self.operationId,
            GoogleVertexAIContracts6.Datasets.SavedQueries.Operations.Request.GetQuery(fields: fields)
        )
    }

    public func delete() async throws(Google.VertexAI.Failure) {
        try await self.contract.datasets.savedQueries.operations.delete(datasetId: self.datasetId, savedQueryId: self.savedQueryId, operationId: self.operationId)
    }

    public func wait(timeout: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil, fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.datasets.savedQueries.operations.wait(
            datasetId: self.datasetId,
            savedQueryId: self.savedQueryId,
            operationId: self.operationId,
            GoogleVertexAIContracts6.Datasets.SavedQueries.Operations.Request.WaitQuery(timeout: timeout, fields: fields)
        )
    }
}
