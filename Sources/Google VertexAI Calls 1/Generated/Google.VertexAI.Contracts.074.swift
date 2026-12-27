public import Google_VertexAI_Contracts_4
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types
public import Google_VertexAI_Types_2
public import Google_VertexAI_Types_3

extension Google.VertexAI.Path.Project.Location {
    public struct NotebookExecutionJobs: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
    }
}

extension Google.VertexAI.Path.Project.Location {
    public var notebookExecutionJobs: Google.VertexAI.Path.Project.Location.NotebookExecutionJobs { .init(contract: contract, projectId: projectId, locationId: locationId) }
}

extension Google.VertexAI.Path.Project.Location.NotebookExecutionJobs {
    public func list(
        filter: String? = nil,
        orderBy: String? = nil,
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        view: GoogleVertexAIContracts4.Projects.Locations.NotebookExecutionJobs.Request.ListQuery.View? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ListNotebookExecutionJobsResponse {
        try await self.contract.projects.locations.notebookExecutionJobs.list(
            projectId: self.projectId,
            locationId: self.locationId,
            GoogleVertexAIContracts4.Projects.Locations.NotebookExecutionJobs.Request.ListQuery(filter: filter, orderBy: orderBy, pageSize: pageSize, pageToken: pageToken, view: view)
        )
    }

    public func create(
        _ query: GoogleVertexAIContracts4.Projects.Locations.NotebookExecutionJobs.Request.CreateQuery,
        _ request: GoogleVertexAIContracts4.Projects.Locations.NotebookExecutionJobs.Request.Create
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.notebookExecutionJobs.create(projectId: self.projectId, locationId: self.locationId, query, request)
    }
}
