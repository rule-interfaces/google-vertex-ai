public import Coder
public import Google_Protocol_Buffers
import Google_VertexAI_Contracts_1
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types
public import Google_VertexAI_Types_2
public import IETF_RFC_3339
public import JSON

extension Google.VertexAI.Path.Project.Location.Dataset {
    public struct DatasetVersions: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let datasetId: String
    }
}

extension Google.VertexAI.Path.Project.Location.Dataset {
    public var datasetVersions: Google.VertexAI.Path.Project.Location.Dataset.DatasetVersions { .init(contract: contract, projectId: projectId, locationId: locationId, datasetId: datasetId) }
}

extension Google.VertexAI.Path.Project.Location.Dataset.DatasetVersions {
    public func list(
        filter: String? = nil,
        orderBy: String? = nil,
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        readMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>? = nil,
        fields: String? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ListDatasetVersionsResponse {
        try await self.contract.projects.locations.datasets.datasetVersions.list(
            projectId: self.projectId,
            locationId: self.locationId,
            datasetId: self.datasetId,
            GoogleVertexAIContracts1.Projects.Locations.Datasets.DatasetVersions.Request.ListQuery(
                filter: filter,
                orderBy: orderBy,
                pageSize: pageSize,
                pageToken: pageToken,
                readMask: readMask,
                fields: fields
            )
        )
    }

    public func create(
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
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.datasets.datasetVersions.create(
            projectId: self.projectId,
            locationId: self.locationId,
            datasetId: self.datasetId,
            GoogleVertexAIContracts1.Projects.Locations.Datasets.DatasetVersions.Request.CreateQuery(fields: fields),
            GoogleVertexAIContracts1.Projects.Locations.Datasets.DatasetVersions.Request.Create(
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
}
