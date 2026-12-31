public import Coder
public import Google_Protocol_Buffers
public import Google_VertexAI_Calls_1
import Google_VertexAI_Contracts_6
public import Google_VertexAI_Types_2

extension Google.VertexAI.Path.Dataset {
    public struct Operation: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let datasetId: String
        package let operationId: String
    }
}

extension Google.VertexAI.Path.Dataset {
    public func operation(_ operationId: String) -> Google.VertexAI.Path.Dataset.Operation { .init(contract: contract, datasetId: datasetId, operationId: operationId) }
}

extension Google.VertexAI.Path.Dataset.Operation {
    public func cancel() async throws(Google.VertexAI.Failure) { try await self.contract.datasets.operations.cancel(datasetId: self.datasetId, operationId: self.operationId) }

    public func get(fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.datasets.operations.get(datasetId: self.datasetId, operationId: self.operationId, GoogleVertexAIContracts6.Datasets.Operations.Request.GetQuery(fields: fields))
    }

    public func delete() async throws(Google.VertexAI.Failure) { try await self.contract.datasets.operations.delete(datasetId: self.datasetId, operationId: self.operationId) }

    public func wait(timeout: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil, fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.datasets.operations.wait(
            datasetId: self.datasetId,
            operationId: self.operationId,
            GoogleVertexAIContracts6.Datasets.Operations.Request.WaitQuery(timeout: timeout, fields: fields)
        )
    }
}
