public import Coder
public import Google_Protocol_Buffers
public import Google_VertexAI_Calls_1
public import Google_VertexAI_Contracts_3
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types
public import Google_VertexAI_Types_2
public import Google_VertexAI_Types_3

extension Google.VertexAI.Path.Project.Location.Featurestore.EntityType {
    public struct Features: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let featurestoreId: String
        package let entityTypeId: String
    }
}

extension Google.VertexAI.Path.Project.Location.Featurestore.EntityType {
    public var features: Google.VertexAI.Path.Project.Location.Featurestore.EntityType.Features {
        .init(contract: contract, projectId: projectId, locationId: locationId, featurestoreId: featurestoreId, entityTypeId: entityTypeId)
    }
}

extension Google.VertexAI.Path.Project.Location.Featurestore.EntityType.Features {
    public func batchCreate(requests: [Google.VertexAI.GoogleCloudAiplatformV1CreateFeatureRequest]) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.featurestores.entityTypes.features.batchCreate(
            projectId: self.projectId,
            locationId: self.locationId,
            featurestoreId: self.featurestoreId,
            entityTypeId: self.entityTypeId,
            GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Features.Request.BatchCreate(requests: requests)
        )
    }

    public func list(
        filter: String? = nil,
        latestStatsCount: Int32? = nil,
        orderBy: String? = nil,
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        readMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ListFeaturesResponse {
        try await self.contract.projects.locations.featurestores.entityTypes.features.list(
            projectId: self.projectId,
            locationId: self.locationId,
            featurestoreId: self.featurestoreId,
            entityTypeId: self.entityTypeId,
            GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Features.Request.ListQuery(
                filter: filter,
                latestStatsCount: latestStatsCount,
                orderBy: orderBy,
                pageSize: pageSize,
                pageToken: pageToken,
                readMask: readMask
            )
        )
    }

    public func create(
        _ query: GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Features.Request.CreateQuery,
        _ request: GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Features.Request.Create
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.featurestores.entityTypes.features.create(
            projectId: self.projectId,
            locationId: self.locationId,
            featurestoreId: self.featurestoreId,
            entityTypeId: self.entityTypeId,
            query,
            request
        )
    }
}
