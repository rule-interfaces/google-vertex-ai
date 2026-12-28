public import Google_VertexAI_Calls_1
public import Google_VertexAI_Contracts_5
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2

extension Google.VertexAI.Path.Project.Location {
    public struct SpecialistPool: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let specialistPoolId: String
    }
}

extension Google.VertexAI.Path.Project.Location {
    public func specialistPool(_ specialistPoolId: String) -> Google.VertexAI.Path.Project.Location.SpecialistPool {
        .init(contract: contract, projectId: projectId, locationId: locationId, specialistPoolId: specialistPoolId)
    }
}

extension Google.VertexAI.Path.Project.Location.SpecialistPool {
    public func get() async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1SpecialistPool {
        try await self.contract.projects.locations.specialistPools.get(projectId: self.projectId, locationId: self.locationId, specialistPoolId: self.specialistPoolId)
    }

    public func update(
        _ query: GoogleVertexAIContracts5.Projects.Locations.SpecialistPools.Request.UpdateQuery,
        _ request: GoogleVertexAIContracts5.Projects.Locations.SpecialistPools.Request.Update
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.specialistPools.update(projectId: self.projectId, locationId: self.locationId, specialistPoolId: self.specialistPoolId, query, request)
    }

    public func delete(force: Bool? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.specialistPools.delete(
            projectId: self.projectId,
            locationId: self.locationId,
            specialistPoolId: self.specialistPoolId,
            GoogleVertexAIContracts5.Projects.Locations.SpecialistPools.Request.DeleteQuery(force: force)
        )
    }
}
