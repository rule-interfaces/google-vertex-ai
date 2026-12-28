public import Google_VertexAI_Calls_1

extension Google.VertexAI.Path.Project.Location.FeatureOnlineStore.FeatureView {
    public struct Operations: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let featureOnlineStoreId: String
        package let featureViewId: String
    }
}

extension Google.VertexAI.Path.Project.Location.FeatureOnlineStore.FeatureView {
    public var operations: Google.VertexAI.Path.Project.Location.FeatureOnlineStore.FeatureView.Operations {
        .init(contract: contract, projectId: projectId, locationId: locationId, featureOnlineStoreId: featureOnlineStoreId, featureViewId: featureViewId)
    }
}
