public import Coder
public import Google_Protocol_Buffers
public import Google_VertexAI_Contracts_1
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2

extension Google.VertexAI.Path.Project.Location.Dataset {
    public struct DatasetVersion: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let datasetId: String
        package let datasetVersionId: String
    }
}

extension Google.VertexAI.Path.Project.Location.Dataset {
    public func datasetVersion(_ datasetVersionId: String) -> Google.VertexAI.Path.Project.Location.Dataset.DatasetVersion {
        .init(contract: contract, projectId: projectId, locationId: locationId, datasetId: datasetId, datasetVersionId: datasetVersionId)
    }
}

extension Google.VertexAI.Path.Project.Location.Dataset.DatasetVersion {
    public func get(readMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1DatasetVersion {
        try await self.contract.projects.locations.datasets.datasetVersions.get(
            projectId: self.projectId,
            locationId: self.locationId,
            datasetId: self.datasetId,
            datasetVersionId: self.datasetVersionId,
            GoogleVertexAIContracts1.Projects.Locations.Datasets.DatasetVersions.Request.GetQuery(readMask: readMask)
        )
    }

    public func update(
        _ query: GoogleVertexAIContracts1.Projects.Locations.Datasets.DatasetVersions.Request.UpdateQuery,
        _ request: GoogleVertexAIContracts1.Projects.Locations.Datasets.DatasetVersions.Request.Update
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1DatasetVersion {
        try await self.contract.projects.locations.datasets.datasetVersions.update(
            projectId: self.projectId,
            locationId: self.locationId,
            datasetId: self.datasetId,
            datasetVersionId: self.datasetVersionId,
            query,
            request
        )
    }

    public func delete() async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.datasets.datasetVersions.delete(
            projectId: self.projectId,
            locationId: self.locationId,
            datasetId: self.datasetId,
            datasetVersionId: self.datasetVersionId
        )
    }

    public func restore() async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.datasets.datasetVersions.restore(
            projectId: self.projectId,
            locationId: self.locationId,
            datasetId: self.datasetId,
            datasetVersionId: self.datasetVersionId
        )
    }
}
