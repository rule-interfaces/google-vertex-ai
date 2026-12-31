public import Coder
public import Google_Protocol_Buffers
public import Google_VertexAI_Calls_1
public import Google_VertexAI_Contracts_3
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import IETF_RFC_3339
public import JSON

extension Google.VertexAI.Path.Project.Location {
    public struct Index: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let indexId: String
    }
}

extension Google.VertexAI.Path.Project.Location {
    public func index(_ indexId: String) -> Google.VertexAI.Path.Project.Location.Index { .init(contract: contract, projectId: projectId, locationId: locationId, indexId: indexId) }
}

extension Google.VertexAI.Path.Project.Location.Index {
    public func get(fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1Index {
        try await self.contract.projects.locations.indexes.get(
            projectId: self.projectId,
            locationId: self.locationId,
            indexId: self.indexId,
            GoogleVertexAIContracts3.Projects.Locations.Indexes.Request.GetQuery(fields: fields)
        )
    }

    public func update(
        updateMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>? = nil,
        fields: String? = nil,
        createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        deployedIndexes: [Google.VertexAI.GoogleCloudAiplatformV1DeployedIndexRef]? = nil,
        description: String? = nil,
        displayName: String? = nil,
        encryptionSpec: Google.VertexAI.GoogleCloudAiplatformV1EncryptionSpec? = nil,
        etag: String? = nil,
        indexStats: Google.VertexAI.GoogleCloudAiplatformV1IndexStats? = nil,
        indexUpdateMethod: GoogleVertexAIContracts3.Projects.Locations.Indexes.Request.Update.IndexUpdateMethod? = nil,
        labels: [String: String]? = nil,
        metadata: JSON? = nil,
        metadataSchemaUri: String? = nil,
        name: String? = nil,
        satisfiesPzi: Bool? = nil,
        satisfiesPzs: Bool? = nil,
        updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.indexes.update(
            projectId: self.projectId,
            locationId: self.locationId,
            indexId: self.indexId,
            GoogleVertexAIContracts3.Projects.Locations.Indexes.Request.UpdateQuery(updateMask: updateMask, fields: fields),
            GoogleVertexAIContracts3.Projects.Locations.Indexes.Request.Update(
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

    public func delete(fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.indexes.delete(
            projectId: self.projectId,
            locationId: self.locationId,
            indexId: self.indexId,
            GoogleVertexAIContracts3.Projects.Locations.Indexes.Request.DeleteQuery(fields: fields)
        )
    }

    public func removeDatapoints(fields: String? = nil, datapointIds: [String]? = nil) async throws(Google.VertexAI.Failure) -> JSON {
        try await self.contract.projects.locations.indexes.removeDatapoints(
            projectId: self.projectId,
            locationId: self.locationId,
            indexId: self.indexId,
            GoogleVertexAIContracts3.Projects.Locations.Indexes.Request.RemoveDatapointsQuery(fields: fields),
            GoogleVertexAIContracts3.Projects.Locations.Indexes.Request.RemoveDatapoints(datapointIds: datapointIds)
        )
    }

    public func upsertDatapoints(
        fields: String? = nil,
        datapoints: [Google.VertexAI.GoogleCloudAiplatformV1IndexDatapoint]? = nil,
        updateMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>? = nil
    ) async throws(Google.VertexAI.Failure) -> JSON {
        try await self.contract.projects.locations.indexes.upsertDatapoints(
            projectId: self.projectId,
            locationId: self.locationId,
            indexId: self.indexId,
            GoogleVertexAIContracts3.Projects.Locations.Indexes.Request.UpsertDatapointsQuery(fields: fields),
            GoogleVertexAIContracts3.Projects.Locations.Indexes.Request.UpsertDatapoints(datapoints: datapoints, updateMask: updateMask)
        )
    }
}
