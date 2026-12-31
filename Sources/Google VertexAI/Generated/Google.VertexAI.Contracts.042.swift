public import Google_VertexAI_Calls_1
import Google_VertexAI_Contracts_6
import Google_VertexAI_Contracts_9
public import JSON

extension Google.VertexAI.Path.Project.Location {
    public struct TuningJob: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let tuningJobId: String
    }
}

extension Google.VertexAI.Path.Project.Location {
    public func tuningJob(_ tuningJobId: String) -> Google.VertexAI.Path.Project.Location.TuningJob {
        .init(contract: contract, projectId: projectId, locationId: locationId, tuningJobId: tuningJobId)
    }
}

extension Google.VertexAI.Path.Project.Location.TuningJob {
    public func cancel(_ request: JSON) async throws(Google.VertexAI.Failure) {
        try await self.contract.projects.locations.tuningJobs.cancel(projectId: self.projectId, locationId: self.locationId, tuningJobId: self.tuningJobId, request)
    }

    public func get(fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1TuningJob {
        try await self.contract.projects.locations.tuningJobs.get(
            projectId: self.projectId,
            locationId: self.locationId,
            tuningJobId: self.tuningJobId,
            GoogleVertexAIContracts6.Projects.Locations.TuningJobs.Request.GetQuery(fields: fields)
        )
    }
}
