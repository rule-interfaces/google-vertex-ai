public import Google_VertexAI_Calls_1
public import Google_VertexAI_Contracts_3
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2

extension Google.VertexAI.Path.Project.Location.MetadataStore {
    public struct Contexts: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let metadataStoreId: String
    }
}

extension Google.VertexAI.Path.Project.Location.MetadataStore {
    public var contexts: Google.VertexAI.Path.Project.Location.MetadataStore.Contexts { .init(contract: contract, projectId: projectId, locationId: locationId, metadataStoreId: metadataStoreId) }
}

extension Google.VertexAI.Path.Project.Location.MetadataStore.Contexts {
    public func list(
        filter: String? = nil,
        orderBy: String? = nil,
        pageSize: Int32? = nil,
        pageToken: String? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ListContextsResponse {
        try await self.contract.projects.locations.metadataStores.contexts.list(
            projectId: self.projectId,
            locationId: self.locationId,
            metadataStoreId: self.metadataStoreId,
            GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Contexts.Request.ListQuery(filter: filter, orderBy: orderBy, pageSize: pageSize, pageToken: pageToken)
        )
    }

    public func create(
        _ query: GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Contexts.Request.CreateQuery,
        _ request: GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Contexts.Request.Create
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1Context {
        try await self.contract.projects.locations.metadataStores.contexts.create(projectId: self.projectId, locationId: self.locationId, metadataStoreId: self.metadataStoreId, query, request)
    }

    public func purge(filter: String, force: Bool? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.metadataStores.contexts.purge(
            projectId: self.projectId,
            locationId: self.locationId,
            metadataStoreId: self.metadataStoreId,
            GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Contexts.Request.Purge(filter: filter, force: force)
        )
    }
}
