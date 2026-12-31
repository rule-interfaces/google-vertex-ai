public import Coder
public import Google_Protocol_Buffers
import Google_VertexAI_Contracts_6
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import IETF_RFC_3339

extension Google.VertexAI.Path.Project.Location {
    public struct Tensorboards: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
    }
}

extension Google.VertexAI.Path.Project.Location {
    public var tensorboards: Google.VertexAI.Path.Project.Location.Tensorboards { .init(contract: contract, projectId: projectId, locationId: locationId) }
}

extension Google.VertexAI.Path.Project.Location.Tensorboards {
    public func list(
        filter: String? = nil,
        orderBy: String? = nil,
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        readMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>? = nil,
        fields: String? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ListTensorboardsResponse {
        try await self.contract.projects.locations.tensorboards.list(
            projectId: self.projectId,
            locationId: self.locationId,
            GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Request.ListQuery(filter: filter, orderBy: orderBy, pageSize: pageSize, pageToken: pageToken, readMask: readMask, fields: fields)
        )
    }

    public func create(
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
        try await self.contract.projects.locations.tensorboards.create(
            projectId: self.projectId,
            locationId: self.locationId,
            GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Request.CreateQuery(fields: fields),
            GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Request.Create(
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
}
