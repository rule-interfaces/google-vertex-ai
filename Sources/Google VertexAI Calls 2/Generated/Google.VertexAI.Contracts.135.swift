public import Google_VertexAI_Calls_1
import Google_VertexAI_Contracts_5
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types
public import Google_VertexAI_Types_3

extension Google.VertexAI.Path.Project.Location.ServingProfile {
    public struct Operations: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let servingProfileId: String
    }
}

extension Google.VertexAI.Path.Project.Location.ServingProfile {
    public var operations: Google.VertexAI.Path.Project.Location.ServingProfile.Operations {
        .init(contract: contract, projectId: projectId, locationId: locationId, servingProfileId: servingProfileId)
    }
}

extension Google.VertexAI.Path.Project.Location.ServingProfile.Operations {
    public func list(
        filter: String? = nil,
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        returnPartialSuccess: Bool? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningListOperationsResponse {
        try await self.contract.projects.locations.servingProfiles.operations.list(
            projectId: self.projectId,
            locationId: self.locationId,
            servingProfileId: self.servingProfileId,
            GoogleVertexAIContracts5.Projects.Locations.ServingProfiles.Operations.Request.ListQuery(
                filter: filter,
                pageSize: pageSize,
                pageToken: pageToken,
                returnPartialSuccess: returnPartialSuccess
            )
        )
    }
}
