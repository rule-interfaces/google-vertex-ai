public import Coder
public import Google_VertexAI_Calls_1
public import Google_VertexAI_Contracts_3
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import IETF_RFC_3339
public import JSON

extension Google.VertexAI.Path.Project.Location.MetadataStore {
    public struct Artifacts: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let metadataStoreId: String
    }
}

extension Google.VertexAI.Path.Project.Location.MetadataStore {
    public var artifacts: Google.VertexAI.Path.Project.Location.MetadataStore.Artifacts { .init(contract: contract, projectId: projectId, locationId: locationId, metadataStoreId: metadataStoreId) }
}

extension Google.VertexAI.Path.Project.Location.MetadataStore.Artifacts {
    public func list(
        filter: String? = nil,
        orderBy: String? = nil,
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        fields: String? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ListArtifactsResponse {
        try await self.contract.projects.locations.metadataStores.artifacts.list(
            projectId: self.projectId,
            locationId: self.locationId,
            metadataStoreId: self.metadataStoreId,
            GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Artifacts.Request.ListQuery(filter: filter, orderBy: orderBy, pageSize: pageSize, pageToken: pageToken, fields: fields)
        )
    }

    public func create(
        artifactId: String? = nil,
        fields: String? = nil,
        createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        description: String? = nil,
        displayName: String? = nil,
        etag: String? = nil,
        labels: [String: String]? = nil,
        metadata: [String: JSON]? = nil,
        name: String? = nil,
        schemaTitle: String? = nil,
        schemaVersion: String? = nil,
        state: GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Artifacts.Request.Create.State? = nil,
        updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        uri: String? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1Artifact {
        try await self.contract.projects.locations.metadataStores.artifacts.create(
            projectId: self.projectId,
            locationId: self.locationId,
            metadataStoreId: self.metadataStoreId,
            GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Artifacts.Request.CreateQuery(artifactId: artifactId, fields: fields),
            GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Artifacts.Request.Create(
                createTime: createTime,
                description: description,
                displayName: displayName,
                etag: etag,
                labels: labels,
                metadata: metadata,
                name: name,
                schemaTitle: schemaTitle,
                schemaVersion: schemaVersion,
                state: state,
                updateTime: updateTime,
                uri: uri
            )
        )
    }

    public func purge(filter: String, fields: String? = nil, force: Bool? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.metadataStores.artifacts.purge(
            projectId: self.projectId,
            locationId: self.locationId,
            metadataStoreId: self.metadataStoreId,
            GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Artifacts.Request.PurgeQuery(fields: fields),
            GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Artifacts.Request.Purge(filter: filter, force: force)
        )
    }
}
