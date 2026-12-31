public import Google_VertexAI_Calls_1
import Google_VertexAI_Contracts_4
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types_2
public import JSON

extension Google.VertexAI.Path.Project.Location {
    public struct NasJob: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let nasJobId: String
    }
}

extension Google.VertexAI.Path.Project.Location {
    public func nasJob(_ nasJobId: String) -> Google.VertexAI.Path.Project.Location.NasJob { .init(contract: contract, projectId: projectId, locationId: locationId, nasJobId: nasJobId) }
}

extension Google.VertexAI.Path.Project.Location.NasJob {
    public func cancel(_ request: JSON) async throws(Google.VertexAI.Failure) {
        try await self.contract.projects.locations.nasJobs.cancel(projectId: self.projectId, locationId: self.locationId, nasJobId: self.nasJobId, request)
    }

    public func get(fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1NasJob {
        try await self.contract.projects.locations.nasJobs.get(
            projectId: self.projectId,
            locationId: self.locationId,
            nasJobId: self.nasJobId,
            GoogleVertexAIContracts4.Projects.Locations.NasJobs.Request.GetQuery(fields: fields)
        )
    }

    public func delete(fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.nasJobs.delete(
            projectId: self.projectId,
            locationId: self.locationId,
            nasJobId: self.nasJobId,
            GoogleVertexAIContracts4.Projects.Locations.NasJobs.Request.DeleteQuery(fields: fields)
        )
    }
}
