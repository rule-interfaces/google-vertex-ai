public import Coder
public import Google_Protocol_Buffers
public import Google_VertexAI_Calls_1
public import Google_VertexAI_Contracts_6
public import Google_VertexAI_Types
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2

extension Google.VertexAI.Path.Dataset {
    public struct DatasetVersion: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let datasetId: String
        package let datasetVersionId: String
    }
}

extension Google.VertexAI.Path.Dataset {
    public func datasetVersion(_ datasetVersionId: String) -> Google.VertexAI.Path.Dataset.DatasetVersion { .init(contract: contract, datasetId: datasetId, datasetVersionId: datasetVersionId) }
}

extension Google.VertexAI.Path.Dataset.DatasetVersion {
    public func get(readMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1DatasetVersion {
        try await self.contract.datasets.datasetVersions.get(
            datasetId: self.datasetId,
            datasetVersionId: self.datasetVersionId,
            GoogleVertexAIContracts6.Datasets.DatasetVersions.Request.GetQuery(readMask: readMask)
        )
    }

    public func update(
        _ query: GoogleVertexAIContracts6.Datasets.DatasetVersions.Request.UpdateQuery,
        _ request: GoogleVertexAIContracts6.Datasets.DatasetVersions.Request.Update
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1DatasetVersion {
        try await self.contract.datasets.datasetVersions.update(datasetId: self.datasetId, datasetVersionId: self.datasetVersionId, query, request)
    }

    public func delete() async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.datasets.datasetVersions.delete(datasetId: self.datasetId, datasetVersionId: self.datasetVersionId)
    }

    public func restore() async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.datasets.datasetVersions.restore(datasetId: self.datasetId, datasetVersionId: self.datasetVersionId)
    }
}
