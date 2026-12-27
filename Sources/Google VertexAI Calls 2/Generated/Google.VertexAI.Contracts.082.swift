public import Google_VertexAI_Calls_1
import Google_VertexAI_Contracts_4
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types
public import Google_VertexAI_Types_3

extension Google.VertexAI.Path.Project.Location.NotebookExecutionJob {
    public struct Operations: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let notebookExecutionJobId: String
    }
}

extension Google.VertexAI.Path.Project.Location.NotebookExecutionJob {
    public var operations: Google.VertexAI.Path.Project.Location.NotebookExecutionJob.Operations {
        .init(contract: contract, projectId: projectId, locationId: locationId, notebookExecutionJobId: notebookExecutionJobId)
    }
}

extension Google.VertexAI.Path.Project.Location.NotebookExecutionJob.Operations {
    public func list(
        filter: String? = nil,
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        returnPartialSuccess: Bool? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningListOperationsResponse {
        try await self.contract.projects.locations.notebookExecutionJobs.operations.list(
            projectId: self.projectId,
            locationId: self.locationId,
            notebookExecutionJobId: self.notebookExecutionJobId,
            GoogleVertexAIContracts4.Projects.Locations.NotebookExecutionJobs.Operations.Request.ListQuery(
                filter: filter,
                pageSize: pageSize,
                pageToken: pageToken,
                returnPartialSuccess: returnPartialSuccess
            )
        )
    }
}
