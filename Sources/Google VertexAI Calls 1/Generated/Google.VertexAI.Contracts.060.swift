public import Google_VertexAI_Contracts_2
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types
public import Google_VertexAI_Types_2
public import Google_VertexAI_Types_3

extension Google.VertexAI.Path.Project.Location {
    public struct FeatureOnlineStores: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
    }
}

extension Google.VertexAI.Path.Project.Location {
    public var featureOnlineStores: Google.VertexAI.Path.Project.Location.FeatureOnlineStores { .init(contract: contract, projectId: projectId, locationId: locationId) }
}

extension Google.VertexAI.Path.Project.Location.FeatureOnlineStores {
    public func list(
        filter: String? = nil,
        orderBy: String? = nil,
        pageSize: Int32? = nil,
        pageToken: String? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ListFeatureOnlineStoresResponse {
        try await self.contract.projects.locations.featureOnlineStores.list(
            projectId: self.projectId,
            locationId: self.locationId,
            GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.Request.ListQuery(filter: filter, orderBy: orderBy, pageSize: pageSize, pageToken: pageToken)
        )
    }

    public func create(
        _ query: GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.Request.CreateQuery,
        _ request: GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.Request.Create
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.featureOnlineStores.create(projectId: self.projectId, locationId: self.locationId, query, request)
    }
}
