public import Google_VertexAI_Calls_1
public import Google_VertexAI_Calls_2
import Google_VertexAI_Contracts_5
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types

extension Google.VertexAI.Path.Project.Location.SpecialistPool {
    public struct Operations: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let specialistPoolId: String
    }
}

extension Google.VertexAI.Path.Project.Location.SpecialistPool {
    public var operations: Google.VertexAI.Path.Project.Location.SpecialistPool.Operations {
        .init(contract: contract, projectId: projectId, locationId: locationId, specialistPoolId: specialistPoolId)
    }
}

extension Google.VertexAI.Path.Project.Location.SpecialistPool.Operations {
    public func list(
        filter: String? = nil,
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        returnPartialSuccess: Bool? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningListOperationsResponse {
        try await self.contract.projects.locations.specialistPools.operations.list(
            projectId: self.projectId,
            locationId: self.locationId,
            specialistPoolId: self.specialistPoolId,
            GoogleVertexAIContracts5.Projects.Locations.SpecialistPools.Operations.Request.ListQuery(
                filter: filter,
                pageSize: pageSize,
                pageToken: pageToken,
                returnPartialSuccess: returnPartialSuccess
            )
        )
    }
}
