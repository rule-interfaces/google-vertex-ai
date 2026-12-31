public import Coder
public import Google_Protocol_Buffers
public import Google_VertexAI_Calls_1
import Google_VertexAI_Contracts_6
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import IETF_RFC_3339

extension Google.VertexAI.Path.Project.Location {
    public struct Tensorboard: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let tensorboardId: String
    }
}

extension Google.VertexAI.Path.Project.Location {
    public func tensorboard(_ tensorboardId: String) -> Google.VertexAI.Path.Project.Location.Tensorboard {
        .init(contract: contract, projectId: projectId, locationId: locationId, tensorboardId: tensorboardId)
    }
}

extension Google.VertexAI.Path.Project.Location.Tensorboard {
    public func batchRead(
        timeSeries: [String]? = nil,
        fields: String? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1BatchReadTensorboardTimeSeriesDataResponse {
        try await self.contract.projects.locations.tensorboards.batchRead(
            projectId: self.projectId,
            locationId: self.locationId,
            tensorboardId: self.tensorboardId,
            GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Request.BatchReadQuery(timeSeries: timeSeries, fields: fields)
        )
    }

    public func get(fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1Tensorboard {
        try await self.contract.projects.locations.tensorboards.get(
            projectId: self.projectId,
            locationId: self.locationId,
            tensorboardId: self.tensorboardId,
            GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Request.GetQuery(fields: fields)
        )
    }

    public func update(
        updateMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>? = nil,
        fields: String? = nil,
        blobStoragePathPrefix: String? = nil,
        createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        description: String? = nil,
        displayName: String? = nil,
        encryptionSpec: Google.VertexAI.GoogleCloudAiplatformV1EncryptionSpec? = nil,
        etag: String? = nil,
        isDefault: Bool? = nil,
        labels: [String: String]? = nil,
        name: String? = nil,
        runCount: Int32? = nil,
        satisfiesPzi: Bool? = nil,
        satisfiesPzs: Bool? = nil,
        updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.tensorboards.update(
            projectId: self.projectId,
            locationId: self.locationId,
            tensorboardId: self.tensorboardId,
            GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Request.UpdateQuery(updateMask: updateMask, fields: fields),
            GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Request.Update(
                blobStoragePathPrefix: blobStoragePathPrefix,
                createTime: createTime,
                description: description,
                displayName: displayName,
                encryptionSpec: encryptionSpec,
                etag: etag,
                isDefault: isDefault,
                labels: labels,
                name: name,
                runCount: runCount,
                satisfiesPzi: satisfiesPzi,
                satisfiesPzs: satisfiesPzs,
                updateTime: updateTime
            )
        )
    }

    public func delete(fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.tensorboards.delete(
            projectId: self.projectId,
            locationId: self.locationId,
            tensorboardId: self.tensorboardId,
            GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Request.DeleteQuery(fields: fields)
        )
    }

    public func readSize(fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ReadTensorboardSizeResponse {
        try await self.contract.projects.locations.tensorboards.readSize(
            projectId: self.projectId,
            locationId: self.locationId,
            tensorboardId: self.tensorboardId,
            GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Request.ReadSizeQuery(fields: fields)
        )
    }

    public func readUsage(fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ReadTensorboardUsageResponse {
        try await self.contract.projects.locations.tensorboards.readUsage(
            projectId: self.projectId,
            locationId: self.locationId,
            tensorboardId: self.tensorboardId,
            GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Request.ReadUsageQuery(fields: fields)
        )
    }
}
