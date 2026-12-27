public import Google_VertexAI_Calls_1
public import Google_VertexAI_Contracts_2
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types
public import Google_VertexAI_Types_2
public import Google_VertexAI_Types_3

extension Google.VertexAI.Path.Project.Location.FeatureOnlineStore {
    public struct FeatureViews: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let featureOnlineStoreId: String
    }
}

extension Google.VertexAI.Path.Project.Location.FeatureOnlineStore {
    public var featureViews: Google.VertexAI.Path.Project.Location.FeatureOnlineStore.FeatureViews {
        .init(contract: contract, projectId: projectId, locationId: locationId, featureOnlineStoreId: featureOnlineStoreId)
    }
}

extension Google.VertexAI.Path.Project.Location.FeatureOnlineStore.FeatureViews {
    public func list(
        filter: String? = nil,
        orderBy: String? = nil,
        pageSize: Int32? = nil,
        pageToken: String? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ListFeatureViewsResponse {
        try await self.contract.projects.locations.featureOnlineStores.featureViews.list(
            projectId: self.projectId,
            locationId: self.locationId,
            featureOnlineStoreId: self.featureOnlineStoreId,
            GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.Request.ListQuery(filter: filter, orderBy: orderBy, pageSize: pageSize, pageToken: pageToken)
        )
    }

    public func create(
        _ query: GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.Request.CreateQuery,
        _ request: GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.Request.Create
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.featureOnlineStores.featureViews.create(
            projectId: self.projectId,
            locationId: self.locationId,
            featureOnlineStoreId: self.featureOnlineStoreId,
            query,
            request
        )
    }
}
