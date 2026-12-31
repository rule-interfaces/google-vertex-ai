import Google_VertexAI_Contracts_2
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types

extension Google.VertexAI.Path.Project.Location.Endpoint {
    public struct Operations: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let endpointId: String
    }
}

extension Google.VertexAI.Path.Project.Location.Endpoint {
    public var operations: Google.VertexAI.Path.Project.Location.Endpoint.Operations { .init(contract: contract, projectId: projectId, locationId: locationId, endpointId: endpointId) }
}

extension Google.VertexAI.Path.Project.Location.Endpoint.Operations {
    public func list(
        filter: String? = nil,
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        returnPartialSuccess: Bool? = nil,
        fields: String? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningListOperationsResponse {
        try await self.contract.projects.locations.endpoints.operations.list(
            projectId: self.projectId,
            locationId: self.locationId,
            endpointId: self.endpointId,
            GoogleVertexAIContracts2.Projects.Locations.Endpoints.Operations.Request.ListQuery(
                filter: filter,
                pageSize: pageSize,
                pageToken: pageToken,
                returnPartialSuccess: returnPartialSuccess,
                fields: fields
            )
        )
    }
}
