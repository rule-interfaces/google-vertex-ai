public import Google_VertexAI_Calls_1
import Google_VertexAI_Contracts_2
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types_2

extension Google.VertexAI.Path.Project.Location.FeatureOnlineStore.FeatureView {
    public struct FeatureViewSync: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let featureOnlineStoreId: String
        package let featureViewId: String
        package let featureViewSyncId: String
    }
}

extension Google.VertexAI.Path.Project.Location.FeatureOnlineStore.FeatureView {
    public func featureViewSync(_ featureViewSyncId: String) -> Google.VertexAI.Path.Project.Location.FeatureOnlineStore.FeatureView.FeatureViewSync {
        .init(contract: contract, projectId: projectId, locationId: locationId, featureOnlineStoreId: featureOnlineStoreId, featureViewId: featureViewId, featureViewSyncId: featureViewSyncId)
    }
}

extension Google.VertexAI.Path.Project.Location.FeatureOnlineStore.FeatureView.FeatureViewSync {
    public func get(fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1FeatureViewSync {
        try await self.contract.projects.locations.featureOnlineStores.featureViews.featureViewSyncs.get(
            projectId: self.projectId,
            locationId: self.locationId,
            featureOnlineStoreId: self.featureOnlineStoreId,
            featureViewId: self.featureViewId,
            featureViewSyncId: self.featureViewSyncId,
            GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.FeatureViewSyncs.Request.GetQuery(fields: fields)
        )
    }
}
