import Google_VertexAI_Contracts_4
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types
public import Google_VertexAI_Types_2

extension Google.VertexAI.Path.Project.Location {
    public struct MigratableResources: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
    }
}

extension Google.VertexAI.Path.Project.Location {
    public var migratableResources: Google.VertexAI.Path.Project.Location.MigratableResources { .init(contract: contract, projectId: projectId, locationId: locationId) }
}

extension Google.VertexAI.Path.Project.Location.MigratableResources {
    public func batchMigrate(
        migrateResourceRequests: [Google.VertexAI.GoogleCloudAiplatformV1MigrateResourceRequest],
        fields: String? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.migratableResources.batchMigrate(
            projectId: self.projectId,
            locationId: self.locationId,
            GoogleVertexAIContracts4.Projects.Locations.MigratableResources.Request.BatchMigrateQuery(fields: fields),
            GoogleVertexAIContracts4.Projects.Locations.MigratableResources.Request.BatchMigrate(migrateResourceRequests: migrateResourceRequests)
        )
    }

    public func search(
        fields: String? = nil,
        filter: String? = nil,
        pageSize: Int32? = nil,
        pageToken: String? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1SearchMigratableResourcesResponse {
        try await self.contract.projects.locations.migratableResources.search(
            projectId: self.projectId,
            locationId: self.locationId,
            GoogleVertexAIContracts4.Projects.Locations.MigratableResources.Request.SearchQuery(fields: fields),
            GoogleVertexAIContracts4.Projects.Locations.MigratableResources.Request.Search(filter: filter, pageSize: pageSize, pageToken: pageToken)
        )
    }
}
