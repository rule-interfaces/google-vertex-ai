public import Coder
public import Google_Protocol_Buffers
public import Google_VertexAI_Contracts_3
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types
public import Google_VertexAI_Types_2
public import Google_VertexAI_Types_3

extension Google.VertexAI.Path.Project.Location {
    public struct Featurestores: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
    }
}

extension Google.VertexAI.Path.Project.Location {
    public var featurestores: Google.VertexAI.Path.Project.Location.Featurestores { .init(contract: contract, projectId: projectId, locationId: locationId) }
}

extension Google.VertexAI.Path.Project.Location.Featurestores {
    public func list(
        filter: String? = nil,
        orderBy: String? = nil,
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        readMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ListFeaturestoresResponse {
        try await self.contract.projects.locations.featurestores.list(
            projectId: self.projectId,
            locationId: self.locationId,
            GoogleVertexAIContracts3.Projects.Locations.Featurestores.Request.ListQuery(filter: filter, orderBy: orderBy, pageSize: pageSize, pageToken: pageToken, readMask: readMask)
        )
    }

    public func create(
        _ query: GoogleVertexAIContracts3.Projects.Locations.Featurestores.Request.CreateQuery,
        _ request: GoogleVertexAIContracts3.Projects.Locations.Featurestores.Request.Create
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.featurestores.create(projectId: self.projectId, locationId: self.locationId, query, request)
    }

    public func searchFeatures(
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        query: String? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1SearchFeaturesResponse {
        try await self.contract.projects.locations.featurestores.searchFeatures(
            projectId: self.projectId,
            locationId: self.locationId,
            GoogleVertexAIContracts3.Projects.Locations.Featurestores.Request.SearchFeaturesQuery(pageSize: pageSize, pageToken: pageToken, query: query)
        )
    }
}
