public import Google_VertexAI_Calls_1
public import Google_VertexAI_Contracts_3
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types
public import Google_VertexAI_Types_2

extension Google.VertexAI.Path.Project.Location.Featurestore.EntityType {
    public struct Feature: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let featurestoreId: String
        package let entityTypeId: String
        package let featureId: String
    }
}

extension Google.VertexAI.Path.Project.Location.Featurestore.EntityType {
    public func feature(_ featureId: String) -> Google.VertexAI.Path.Project.Location.Featurestore.EntityType.Feature {
        .init(contract: contract, projectId: projectId, locationId: locationId, featurestoreId: featurestoreId, entityTypeId: entityTypeId, featureId: featureId)
    }
}

extension Google.VertexAI.Path.Project.Location.Featurestore.EntityType.Feature {
    public func get() async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1Feature {
        try await self.contract.projects.locations.featurestores.entityTypes.features.get(
            projectId: self.projectId,
            locationId: self.locationId,
            featurestoreId: self.featurestoreId,
            entityTypeId: self.entityTypeId,
            featureId: self.featureId
        )
    }

    public func update(
        _ query: GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Features.Request.UpdateQuery,
        _ request: GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Features.Request.Update
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1Feature {
        try await self.contract.projects.locations.featurestores.entityTypes.features.update(
            projectId: self.projectId,
            locationId: self.locationId,
            featurestoreId: self.featurestoreId,
            entityTypeId: self.entityTypeId,
            featureId: self.featureId,
            query,
            request
        )
    }

    public func delete() async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.featurestores.entityTypes.features.delete(
            projectId: self.projectId,
            locationId: self.locationId,
            featurestoreId: self.featurestoreId,
            entityTypeId: self.entityTypeId,
            featureId: self.featureId
        )
    }
}
