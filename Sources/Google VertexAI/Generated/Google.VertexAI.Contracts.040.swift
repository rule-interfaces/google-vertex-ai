public import Coder
public import Google_Protocol_Buffers
public import Google_VertexAI_Calls_1
public import Google_VertexAI_Contracts_6
public import Google_VertexAI_Types
public import Google_VertexAI_Types_2

extension Google.VertexAI.Path {
    public struct Dataset: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let datasetId: String
    }
}

extension Google.VertexAI.Path {
    public func dataset(_ datasetId: String) -> Google.VertexAI.Path.Dataset { .init(contract: contract, datasetId: datasetId) }
}

extension Google.VertexAI.Path.Dataset {
    public func get(readMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1Dataset {
        try await self.contract.datasets.get(datasetId: self.datasetId, GoogleVertexAIContracts6.Datasets.Request.GetQuery(readMask: readMask))
    }

    public func update(
        _ query: GoogleVertexAIContracts6.Datasets.Request.UpdateQuery,
        _ request: GoogleVertexAIContracts6.Datasets.Request.Update
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1Dataset {
        try await self.contract.datasets.update(datasetId: self.datasetId, query, request)
    }

    public func delete() async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation { try await self.contract.datasets.delete(datasetId: self.datasetId) }
}
