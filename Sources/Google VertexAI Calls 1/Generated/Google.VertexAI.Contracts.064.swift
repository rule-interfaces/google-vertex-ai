public import Coder
public import Google_Protocol_Buffers
import Google_VertexAI_Contracts_3
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import IETF_RFC_3339

extension Google.VertexAI.Path.Project.Location {
    public struct IndexEndpoints: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
    }
}

extension Google.VertexAI.Path.Project.Location {
    public var indexEndpoints: Google.VertexAI.Path.Project.Location.IndexEndpoints { .init(contract: contract, projectId: projectId, locationId: locationId) }
}

extension Google.VertexAI.Path.Project.Location.IndexEndpoints {
    public func list(
        filter: String? = nil,
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        readMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>? = nil,
        fields: String? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ListIndexEndpointsResponse {
        try await self.contract.projects.locations.indexEndpoints.list(
            projectId: self.projectId,
            locationId: self.locationId,
            GoogleVertexAIContracts3.Projects.Locations.IndexEndpoints.Request.ListQuery(filter: filter, pageSize: pageSize, pageToken: pageToken, readMask: readMask, fields: fields)
        )
    }

    public func create(
        fields: String? = nil,
        createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        deployedIndexes: [Google.VertexAI.GoogleCloudAiplatformV1DeployedIndex]? = nil,
        description: String? = nil,
        displayName: String? = nil,
        enablePrivateServiceConnect: Bool? = nil,
        encryptionSpec: Google.VertexAI.GoogleCloudAiplatformV1EncryptionSpec? = nil,
        etag: String? = nil,
        labels: [String: String]? = nil,
        name: String? = nil,
        network: String? = nil,
        privateServiceConnectConfig: Google.VertexAI.GoogleCloudAiplatformV1PrivateServiceConnectConfig? = nil,
        publicEndpointDomainName: String? = nil,
        publicEndpointEnabled: Bool? = nil,
        satisfiesPzi: Bool? = nil,
        satisfiesPzs: Bool? = nil,
        updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.indexEndpoints.create(
            projectId: self.projectId,
            locationId: self.locationId,
            GoogleVertexAIContracts3.Projects.Locations.IndexEndpoints.Request.CreateQuery(fields: fields),
            GoogleVertexAIContracts3.Projects.Locations.IndexEndpoints.Request.Create(
                createTime: createTime,
                deployedIndexes: deployedIndexes,
                description: description,
                displayName: displayName,
                enablePrivateServiceConnect: enablePrivateServiceConnect,
                encryptionSpec: encryptionSpec,
                etag: etag,
                labels: labels,
                name: name,
                network: network,
                privateServiceConnectConfig: privateServiceConnectConfig,
                publicEndpointDomainName: publicEndpointDomainName,
                publicEndpointEnabled: publicEndpointEnabled,
                satisfiesPzi: satisfiesPzi,
                satisfiesPzs: satisfiesPzs,
                updateTime: updateTime
            )
        )
    }
}
