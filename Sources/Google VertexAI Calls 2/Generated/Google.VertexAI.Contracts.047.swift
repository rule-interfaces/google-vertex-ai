public import Google_VertexAI_Calls_1
public import Google_VertexAI_Contracts_3
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2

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
    public func get() async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1Artifact {
        try await self.contract.projects.locations.metadataStores.artifacts.get(
            projectId: self.projectId,
            locationId: self.locationId,
            metadataStoreId: self.metadataStoreId,
            artifactId: self.artifactId
        )
    }

    public func update(
        _ query: GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Artifacts.Request.UpdateQuery,
        _ request: GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Artifacts.Request.Update
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1Artifact {
        try await self.contract.projects.locations.metadataStores.artifacts.update(
            projectId: self.projectId,
            locationId: self.locationId,
            metadataStoreId: self.metadataStoreId,
            artifactId: self.artifactId,
            query,
            request
        )
    }

    public func delete(etag: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.metadataStores.artifacts.delete(
            projectId: self.projectId,
            locationId: self.locationId,
            metadataStoreId: self.metadataStoreId,
            artifactId: self.artifactId,
            GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Artifacts.Request.DeleteQuery(etag: etag)
        )
    }

    public func queryArtifactLineageSubgraph(filter: String? = nil, maxHops: Int32? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1LineageSubgraph {
        try await self.contract.projects.locations.metadataStores.artifacts.queryArtifactLineageSubgraph(
            projectId: self.projectId,
            locationId: self.locationId,
            metadataStoreId: self.metadataStoreId,
            artifactId: self.artifactId,
            GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Artifacts.Request.QueryArtifactLineageSubgraphQuery(filter: filter, maxHops: maxHops)
        )
    }
}
