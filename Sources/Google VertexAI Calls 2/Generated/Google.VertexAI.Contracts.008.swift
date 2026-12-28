public import Google_VertexAI_Calls_1
public import Google_VertexAI_Contracts_2
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types
public import Google_VertexAI_Types_2

extension Google.VertexAI.Path.Project.Location.FeatureGroup {
    public struct Feature: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let featureGroupId: String
        package let featureId: String
    }
}

extension Google.VertexAI.Path.Project.Location.FeatureGroup {
    public func feature(_ featureId: String) -> Google.VertexAI.Path.Project.Location.FeatureGroup.Feature {
        .init(contract: contract, projectId: projectId, locationId: locationId, featureGroupId: featureGroupId, featureId: featureId)
    }
}

extension Google.VertexAI.Path.Project.Location.FeatureGroup.Feature {
    public func get() async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1Feature {
        try await self.contract.projects.locations.featureGroups.features.get(projectId: self.projectId, locationId: self.locationId, featureGroupId: self.featureGroupId, featureId: self.featureId)
    }

    public func update(
        _ query: GoogleVertexAIContracts2.Projects.Locations.FeatureGroups.Features.Request.UpdateQuery,
        _ request: GoogleVertexAIContracts2.Projects.Locations.FeatureGroups.Features.Request.Update
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.featureGroups.features.update(
            projectId: self.projectId,
            locationId: self.locationId,
            featureGroupId: self.featureGroupId,
            featureId: self.featureId,
            query,
            request
        )
    }

    public func delete() async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.featureGroups.features.delete(projectId: self.projectId, locationId: self.locationId, featureGroupId: self.featureGroupId, featureId: self.featureId)
    }
}
