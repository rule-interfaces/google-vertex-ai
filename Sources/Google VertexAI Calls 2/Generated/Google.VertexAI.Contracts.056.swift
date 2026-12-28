public import Google_VertexAI_Calls_1
public import Google_VertexAI_Contracts_3
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2

extension Google.VertexAI.Path.Project.Location.MetadataStore {
    public struct MetadataSchemas: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let metadataStoreId: String
    }
}

extension Google.VertexAI.Path.Project.Location.MetadataStore {
    public var metadataSchemas: Google.VertexAI.Path.Project.Location.MetadataStore.MetadataSchemas {
        .init(contract: contract, projectId: projectId, locationId: locationId, metadataStoreId: metadataStoreId)
    }
}

extension Google.VertexAI.Path.Project.Location.MetadataStore.MetadataSchemas {
    public func list(
        filter: String? = nil,
        pageSize: Int32? = nil,
        pageToken: String? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ListMetadataSchemasResponse {
        try await self.contract.projects.locations.metadataStores.metadataSchemas.list(
            projectId: self.projectId,
            locationId: self.locationId,
            metadataStoreId: self.metadataStoreId,
            GoogleVertexAIContracts3.Projects.Locations.MetadataStores.MetadataSchemas.Request.ListQuery(filter: filter, pageSize: pageSize, pageToken: pageToken)
        )
    }

    public func create(
        _ query: GoogleVertexAIContracts3.Projects.Locations.MetadataStores.MetadataSchemas.Request.CreateQuery,
        _ request: GoogleVertexAIContracts3.Projects.Locations.MetadataStores.MetadataSchemas.Request.Create
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1MetadataSchema {
        try await self.contract.projects.locations.metadataStores.metadataSchemas.create(projectId: self.projectId, locationId: self.locationId, metadataStoreId: self.metadataStoreId, query, request)
    }
}
