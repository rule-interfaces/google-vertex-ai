public import Coder
public import Google_Protocol_Buffers
public import Google_VertexAI_Calls_1
public import Google_VertexAI_Contracts_3
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types
public import Google_VertexAI_Types_2
public import Google_VertexAI_Types_3

extension Google.VertexAI.Path.Project.Location.Featurestore {
    public struct EntityTypes: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let featurestoreId: String
    }
}

extension Google.VertexAI.Path.Project.Location.Featurestore {
    public var entityTypes: Google.VertexAI.Path.Project.Location.Featurestore.EntityTypes { .init(contract: contract, projectId: projectId, locationId: locationId, featurestoreId: featurestoreId) }
}

extension Google.VertexAI.Path.Project.Location.Featurestore.EntityTypes {
    public func list(
        filter: String? = nil,
        orderBy: String? = nil,
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        readMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ListEntityTypesResponse {
        try await self.contract.projects.locations.featurestores.entityTypes.list(
            projectId: self.projectId,
            locationId: self.locationId,
            featurestoreId: self.featurestoreId,
            GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Request.ListQuery(filter: filter, orderBy: orderBy, pageSize: pageSize, pageToken: pageToken, readMask: readMask)
        )
    }

    public func create(
        _ query: GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Request.CreateQuery,
        _ request: GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Request.Create
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.featurestores.entityTypes.create(projectId: self.projectId, locationId: self.locationId, featurestoreId: self.featurestoreId, query, request)
    }
}
