public import Coder
public import Google_Protocol_Buffers
public import Google_VertexAI_Contracts_3
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import IETF_RFC_3339
public import JSON

extension Google.VertexAI.Path.Project.Location {
    public struct Indexes: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
    }
}

extension Google.VertexAI.Path.Project.Location {
    public var indexes: Google.VertexAI.Path.Project.Location.Indexes { .init(contract: contract, projectId: projectId, locationId: locationId) }
}

extension Google.VertexAI.Path.Project.Location.Indexes {
    public func list(
        filter: String? = nil,
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        readMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>? = nil,
        fields: String? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ListIndexesResponse {
        try await self.contract.projects.locations.indexes.list(
            projectId: self.projectId,
            locationId: self.locationId,
            GoogleVertexAIContracts3.Projects.Locations.Indexes.Request.ListQuery(filter: filter, pageSize: pageSize, pageToken: pageToken, readMask: readMask, fields: fields)
        )
    }

    public func create(
        fields: String? = nil,
        createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        deployedIndexes: [Google.VertexAI.GoogleCloudAiplatformV1DeployedIndexRef]? = nil,
        description: String? = nil,
        displayName: String? = nil,
        encryptionSpec: Google.VertexAI.GoogleCloudAiplatformV1EncryptionSpec? = nil,
        etag: String? = nil,
        indexStats: Google.VertexAI.GoogleCloudAiplatformV1IndexStats? = nil,
        indexUpdateMethod: GoogleVertexAIContracts3.Projects.Locations.Indexes.Request.Create.IndexUpdateMethod? = nil,
        labels: [String: String]? = nil,
        metadata: JSON? = nil,
        metadataSchemaUri: String? = nil,
        name: String? = nil,
        satisfiesPzi: Bool? = nil,
        satisfiesPzs: Bool? = nil,
        updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.indexes.create(
            projectId: self.projectId,
            locationId: self.locationId,
            GoogleVertexAIContracts3.Projects.Locations.Indexes.Request.CreateQuery(fields: fields),
            GoogleVertexAIContracts3.Projects.Locations.Indexes.Request.Create(
                createTime: createTime,
                deployedIndexes: deployedIndexes,
                description: description,
                displayName: displayName,
                encryptionSpec: encryptionSpec,
                etag: etag,
                indexStats: indexStats,
                indexUpdateMethod: indexUpdateMethod,
                labels: labels,
                metadata: metadata,
                metadataSchemaUri: metadataSchemaUri,
                name: name,
                satisfiesPzi: satisfiesPzi,
                satisfiesPzs: satisfiesPzs,
                updateTime: updateTime
            )
        )
    }
}
