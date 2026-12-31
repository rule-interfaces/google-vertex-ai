public import Google_VertexAI_Calls_1
public import Google_VertexAI_Contracts_4
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types_2
public import JSON

extension Google.VertexAI.Path.Project.Location {
    public struct NotebookRuntime: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let notebookRuntimeId: String
    }
}

extension Google.VertexAI.Path.Project.Location {
    public func notebookRuntime(_ notebookRuntimeId: String) -> Google.VertexAI.Path.Project.Location.NotebookRuntime {
        .init(contract: contract, projectId: projectId, locationId: locationId, notebookRuntimeId: notebookRuntimeId)
    }
}

extension Google.VertexAI.Path.Project.Location.NotebookRuntime {
    public func get(fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1NotebookRuntime {
        try await self.contract.projects.locations.notebookRuntimes.get(
            projectId: self.projectId,
            locationId: self.locationId,
            notebookRuntimeId: self.notebookRuntimeId,
            GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimes.Request.GetQuery(fields: fields)
        )
    }

    public func delete(fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.notebookRuntimes.delete(
            projectId: self.projectId,
            locationId: self.locationId,
            notebookRuntimeId: self.notebookRuntimeId,
            GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimes.Request.DeleteQuery(fields: fields)
        )
    }

    public func start(
        _ query: GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimes.Request.StartQuery,
        _ request: JSON
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.notebookRuntimes.start(projectId: self.projectId, locationId: self.locationId, notebookRuntimeId: self.notebookRuntimeId, query, request)
    }

    public func stop(
        _ query: GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimes.Request.StopQuery,
        _ request: JSON
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.notebookRuntimes.stop(projectId: self.projectId, locationId: self.locationId, notebookRuntimeId: self.notebookRuntimeId, query, request)
    }

    public func upgrade(
        _ query: GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimes.Request.UpgradeQuery,
        _ request: JSON
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.notebookRuntimes.upgrade(projectId: self.projectId, locationId: self.locationId, notebookRuntimeId: self.notebookRuntimeId, query, request)
    }
}
