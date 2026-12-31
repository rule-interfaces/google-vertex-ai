public import Coder
public import Google_Protocol_Buffers
import Google_VertexAI_Contracts_1
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import IETF_RFC_3339
public import JSON

extension Google.VertexAI.Path.Project.Location {
    public struct Datasets: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
    }
}

extension Google.VertexAI.Path.Project.Location {
    public var datasets: Google.VertexAI.Path.Project.Location.Datasets { .init(contract: contract, projectId: projectId, locationId: locationId) }
}

extension Google.VertexAI.Path.Project.Location.Datasets {
    public func list(
        filter: String? = nil,
        orderBy: String? = nil,
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        readMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>? = nil,
        fields: String? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ListDatasetsResponse {
        try await self.contract.projects.locations.datasets.list(
            projectId: self.projectId,
            locationId: self.locationId,
            GoogleVertexAIContracts1.Projects.Locations.Datasets.Request.ListQuery(filter: filter, orderBy: orderBy, pageSize: pageSize, pageToken: pageToken, readMask: readMask, fields: fields)
        )
    }

    public func create(
        fields: String? = nil,
        createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        dataItemCount: Coder::Coder.Text<Int64>? = nil,
        description: String? = nil,
        displayName: String? = nil,
        encryptionSpec: Google.VertexAI.GoogleCloudAiplatformV1EncryptionSpec? = nil,
        etag: String? = nil,
        labels: [String: String]? = nil,
        metadata: JSON? = nil,
        metadataArtifact: String? = nil,
        metadataSchemaUri: String? = nil,
        modelReference: String? = nil,
        name: String? = nil,
        satisfiesPzi: Bool? = nil,
        satisfiesPzs: Bool? = nil,
        savedQueries: [Google.VertexAI.GoogleCloudAiplatformV1SavedQuery]? = nil,
        updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.datasets.create(
            projectId: self.projectId,
            locationId: self.locationId,
            GoogleVertexAIContracts1.Projects.Locations.Datasets.Request.CreateQuery(fields: fields),
            GoogleVertexAIContracts1.Projects.Locations.Datasets.Request.Create(
                createTime: createTime,
                dataItemCount: dataItemCount,
                description: description,
                displayName: displayName,
                encryptionSpec: encryptionSpec,
                etag: etag,
                labels: labels,
                metadata: metadata,
                metadataArtifact: metadataArtifact,
                metadataSchemaUri: metadataSchemaUri,
                modelReference: modelReference,
                name: name,
                satisfiesPzi: satisfiesPzi,
                satisfiesPzs: satisfiesPzs,
                savedQueries: savedQueries,
                updateTime: updateTime
            )
        )
    }
}
