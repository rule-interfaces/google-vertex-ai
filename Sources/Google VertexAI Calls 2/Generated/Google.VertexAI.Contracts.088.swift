public import Google_VertexAI_Calls_1
import Google_VertexAI_Contracts_4
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types
public import Google_VertexAI_Types_3

extension Google.VertexAI.Path.Project.Location.NotebookRuntime {
    public struct Operations: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let notebookRuntimeId: String
    }
}

extension Google.VertexAI.Path.Project.Location.NotebookRuntime {
    public var operations: Google.VertexAI.Path.Project.Location.NotebookRuntime.Operations {
        .init(contract: contract, projectId: projectId, locationId: locationId, notebookRuntimeId: notebookRuntimeId)
    }
}

extension Google.VertexAI.Path.Project.Location.NotebookRuntime.Operations {
    public func list(
        filter: String? = nil,
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        returnPartialSuccess: Bool? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningListOperationsResponse {
        try await self.contract.projects.locations.notebookRuntimes.operations.list(
            projectId: self.projectId,
            locationId: self.locationId,
            notebookRuntimeId: self.notebookRuntimeId,
            GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimes.Operations.Request.ListQuery(
                filter: filter,
                pageSize: pageSize,
                pageToken: pageToken,
                returnPartialSuccess: returnPartialSuccess
            )
        )
    }
}
