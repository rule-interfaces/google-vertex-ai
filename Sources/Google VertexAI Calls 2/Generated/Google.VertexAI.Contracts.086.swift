public import Google_VertexAI_Calls_1
public import Google_VertexAI_Contracts_4
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types_2

extension Google.VertexAI.Path.Project.Location {
    public struct NotebookExecutionJob: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let notebookExecutionJobId: String
    }
}

extension Google.VertexAI.Path.Project.Location {
    public func notebookExecutionJob(_ notebookExecutionJobId: String) -> Google.VertexAI.Path.Project.Location.NotebookExecutionJob {
        .init(contract: contract, projectId: projectId, locationId: locationId, notebookExecutionJobId: notebookExecutionJobId)
    }
}

extension Google.VertexAI.Path.Project.Location.NotebookExecutionJob {
    public func get(
        view: GoogleVertexAIContracts4.Projects.Locations.NotebookExecutionJobs.Request.GetQuery.View? = nil,
        fields: String? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1NotebookExecutionJob {
        try await self.contract.projects.locations.notebookExecutionJobs.get(
            projectId: self.projectId,
            locationId: self.locationId,
            notebookExecutionJobId: self.notebookExecutionJobId,
            GoogleVertexAIContracts4.Projects.Locations.NotebookExecutionJobs.Request.GetQuery(view: view, fields: fields)
        )
    }

    public func delete(fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.notebookExecutionJobs.delete(
            projectId: self.projectId,
            locationId: self.locationId,
            notebookExecutionJobId: self.notebookExecutionJobId,
            GoogleVertexAIContracts4.Projects.Locations.NotebookExecutionJobs.Request.DeleteQuery(fields: fields)
        )
    }
}
