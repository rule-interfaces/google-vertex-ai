public import Coder
public import Google_Protocol_Buffers
import Google_VertexAI_Contracts_1
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import IETF_RFC_3339
public import JSON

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
    public func get(
        readMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>? = nil,
        fields: String? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1DatasetVersion {
        try await self.contract.projects.locations.datasets.datasetVersions.get(
            projectId: self.projectId,
            locationId: self.locationId,
            datasetId: self.datasetId,
            datasetVersionId: self.datasetVersionId,
            GoogleVertexAIContracts1.Projects.Locations.Datasets.DatasetVersions.Request.GetQuery(readMask: readMask, fields: fields)
        )
    }

    public func update(
        updateMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>? = nil,
        fields: String? = nil,
        bigQueryDatasetName: String? = nil,
        createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        displayName: String? = nil,
        etag: String? = nil,
        metadata: JSON? = nil,
        modelReference: String? = nil,
        name: String? = nil,
        satisfiesPzi: Bool? = nil,
        satisfiesPzs: Bool? = nil,
        updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1DatasetVersion {
        try await self.contract.projects.locations.datasets.datasetVersions.update(
            projectId: self.projectId,
            locationId: self.locationId,
            datasetId: self.datasetId,
            datasetVersionId: self.datasetVersionId,
            GoogleVertexAIContracts1.Projects.Locations.Datasets.DatasetVersions.Request.UpdateQuery(updateMask: updateMask, fields: fields),
            GoogleVertexAIContracts1.Projects.Locations.Datasets.DatasetVersions.Request.Update(
                bigQueryDatasetName: bigQueryDatasetName,
                createTime: createTime,
                displayName: displayName,
                etag: etag,
                metadata: metadata,
                modelReference: modelReference,
                name: name,
                satisfiesPzi: satisfiesPzi,
                satisfiesPzs: satisfiesPzs,
                updateTime: updateTime
            )
        )
    }

    public func delete(fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.datasets.datasetVersions.delete(
            projectId: self.projectId,
            locationId: self.locationId,
            datasetId: self.datasetId,
            datasetVersionId: self.datasetVersionId,
            GoogleVertexAIContracts1.Projects.Locations.Datasets.DatasetVersions.Request.DeleteQuery(fields: fields)
        )
    }

    public func restore(fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.datasets.datasetVersions.restore(
            projectId: self.projectId,
            locationId: self.locationId,
            datasetId: self.datasetId,
            datasetVersionId: self.datasetVersionId,
            GoogleVertexAIContracts1.Projects.Locations.Datasets.DatasetVersions.Request.RestoreQuery(fields: fields)
        )
    }
}
