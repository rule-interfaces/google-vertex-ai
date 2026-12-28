public import Google_VertexAI_Calls_1

extension Google.VertexAI.Path.Project.Location.FeatureGroup.Feature {
    public struct Operations: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let featureGroupId: String
        package let featureId: String
    }
}

extension Google.VertexAI.Path.Project.Location.FeatureGroup.Feature {
    public var operations: Google.VertexAI.Path.Project.Location.FeatureGroup.Feature.Operations {
        .init(contract: contract, projectId: projectId, locationId: locationId, featureGroupId: featureGroupId, featureId: featureId)
    }
}
