public import Google_VertexAI_Calls_1
import Google_VertexAI_Contracts_4
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types_2
public import JSON

extension Google.VertexAI.Path.Project.Location {
    public struct PipelineJob: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let pipelineJobId: String
    }
}

extension Google.VertexAI.Path.Project.Location {
    public func pipelineJob(_ pipelineJobId: String) -> Google.VertexAI.Path.Project.Location.PipelineJob {
        .init(contract: contract, projectId: projectId, locationId: locationId, pipelineJobId: pipelineJobId)
    }
}

extension Google.VertexAI.Path.Project.Location.PipelineJob {
    public func cancel(_ request: JSON) async throws(Google.VertexAI.Failure) {
        try await self.contract.projects.locations.pipelineJobs.cancel(projectId: self.projectId, locationId: self.locationId, pipelineJobId: self.pipelineJobId, request)
    }

    public func get(fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1PipelineJob {
        try await self.contract.projects.locations.pipelineJobs.get(
            projectId: self.projectId,
            locationId: self.locationId,
            pipelineJobId: self.pipelineJobId,
            GoogleVertexAIContracts4.Projects.Locations.PipelineJobs.Request.GetQuery(fields: fields)
        )
    }

    public func delete(fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.pipelineJobs.delete(
            projectId: self.projectId,
            locationId: self.locationId,
            pipelineJobId: self.pipelineJobId,
            GoogleVertexAIContracts4.Projects.Locations.PipelineJobs.Request.DeleteQuery(fields: fields)
        )
    }
}
