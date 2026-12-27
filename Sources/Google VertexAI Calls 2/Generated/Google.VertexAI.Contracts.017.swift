public import Google_VertexAI_Calls_1
import Google_VertexAI_Contracts_3
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types
public import Google_VertexAI_Types_3

extension Google.VertexAI.Path.Project.Location.Featurestore.EntityType.Feature {
    public struct Operations: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let featurestoreId: String
        package let entityTypeId: String
        package let featureId: String
    }
}

extension Google.VertexAI.Path.Project.Location.Featurestore.EntityType.Feature {
    public var operations: Google.VertexAI.Path.Project.Location.Featurestore.EntityType.Feature.Operations {
        .init(contract: contract, projectId: projectId, locationId: locationId, featurestoreId: featurestoreId, entityTypeId: entityTypeId, featureId: featureId)
    }
}

extension Google.VertexAI.Path.Project.Location.Featurestore.EntityType.Feature.Operations {
    public func list(
        filter: String? = nil,
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        returnPartialSuccess: Bool? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningListOperationsResponse {
        try await self.contract.projects.locations.featurestores.entityTypes.features.operations.list(
            projectId: self.projectId,
            locationId: self.locationId,
            featurestoreId: self.featurestoreId,
            entityTypeId: self.entityTypeId,
            featureId: self.featureId,
            GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Features.Operations.Request.ListQuery(
                filter: filter,
                pageSize: pageSize,
                pageToken: pageToken,
                returnPartialSuccess: returnPartialSuccess
            )
        )
    }
}
