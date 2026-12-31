public import Coder
public import Google_Protocol_Buffers
public import Google_VertexAI_Calls_1
public import Google_VertexAI_Contracts_3
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import IETF_RFC_3339
public import JSON

extension Google.VertexAI.Path.Project.Location.MetadataStore {
    public struct Artifact: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let metadataStoreId: String
        package let artifactId: String
    }
}

extension Google.VertexAI.Path.Project.Location.MetadataStore {
    public func artifact(_ artifactId: String) -> Google.VertexAI.Path.Project.Location.MetadataStore.Artifact {
        .init(contract: contract, projectId: projectId, locationId: locationId, metadataStoreId: metadataStoreId, artifactId: artifactId)
    }
}

extension Google.VertexAI.Path.Project.Location.MetadataStore.Artifact {
    public func get(fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1Artifact {
        try await self.contract.projects.locations.metadataStores.artifacts.get(
            projectId: self.projectId,
            locationId: self.locationId,
            metadataStoreId: self.metadataStoreId,
            artifactId: self.artifactId,
            GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Artifacts.Request.GetQuery(fields: fields)
        )
    }

    public func update(
        allowMissing: Bool? = nil,
        updateMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>? = nil,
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
        state: GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Artifacts.Request.Update.State? = nil,
        updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        uri: String? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1Artifact {
        try await self.contract.projects.locations.metadataStores.artifacts.update(
            projectId: self.projectId,
            locationId: self.locationId,
            metadataStoreId: self.metadataStoreId,
            artifactId: self.artifactId,
            GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Artifacts.Request.UpdateQuery(allowMissing: allowMissing, updateMask: updateMask, fields: fields),
            GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Artifacts.Request.Update(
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

    public func delete(etag: String? = nil, fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.metadataStores.artifacts.delete(
            projectId: self.projectId,
            locationId: self.locationId,
            metadataStoreId: self.metadataStoreId,
            artifactId: self.artifactId,
            GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Artifacts.Request.DeleteQuery(etag: etag, fields: fields)
        )
    }

    public func queryArtifactLineageSubgraph(
        filter: String? = nil,
        maxHops: Int32? = nil,
        fields: String? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1LineageSubgraph {
        try await self.contract.projects.locations.metadataStores.artifacts.queryArtifactLineageSubgraph(
            projectId: self.projectId,
            locationId: self.locationId,
            metadataStoreId: self.metadataStoreId,
            artifactId: self.artifactId,
            GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Artifacts.Request.QueryArtifactLineageSubgraphQuery(filter: filter, maxHops: maxHops, fields: fields)
        )
    }
}
