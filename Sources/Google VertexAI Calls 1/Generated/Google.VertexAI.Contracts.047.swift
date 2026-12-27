public import Coder
public import Google_Protocol_Buffers
public import Google_VertexAI_Contracts_2
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types
public import Google_VertexAI_Types_2
public import Google_VertexAI_Types_3

extension Google.VertexAI.Path.Project.Location {
    public struct Endpoints: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
    }
}

extension Google.VertexAI.Path.Project.Location {
    public var endpoints: Google.VertexAI.Path.Project.Location.Endpoints { .init(contract: contract, projectId: projectId, locationId: locationId) }
}

extension Google.VertexAI.Path.Project.Location.Endpoints {
    public func list(
        filter: String? = nil,
        gdcZone: String? = nil,
        orderBy: String? = nil,
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        readMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ListEndpointsResponse {
        try await self.contract.projects.locations.endpoints.list(
            projectId: self.projectId,
            locationId: self.locationId,
            GoogleVertexAIContracts2.Projects.Locations.Endpoints.Request.ListQuery(filter: filter, gdcZone: gdcZone, orderBy: orderBy, pageSize: pageSize, pageToken: pageToken, readMask: readMask)
        )
    }

    public func create(
        _ query: GoogleVertexAIContracts2.Projects.Locations.Endpoints.Request.CreateQuery,
        _ request: GoogleVertexAIContracts2.Projects.Locations.Endpoints.Request.Create
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.endpoints.create(projectId: self.projectId, locationId: self.locationId, query, request)
    }
}
