public import Google_VertexAI_Calls_1
import Google_VertexAI_Contracts_4
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types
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
    public func get() async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1NotebookRuntime {
        try await self.contract.projects.locations.notebookRuntimes.get(projectId: self.projectId, locationId: self.locationId, notebookRuntimeId: self.notebookRuntimeId)
    }

    public func delete() async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.notebookRuntimes.delete(projectId: self.projectId, locationId: self.locationId, notebookRuntimeId: self.notebookRuntimeId)
    }

    public func start(_ request: JSON) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.notebookRuntimes.start(projectId: self.projectId, locationId: self.locationId, notebookRuntimeId: self.notebookRuntimeId, request)
    }

    public func stop(_ request: JSON) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.notebookRuntimes.stop(projectId: self.projectId, locationId: self.locationId, notebookRuntimeId: self.notebookRuntimeId, request)
    }

    public func upgrade(_ request: JSON) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.notebookRuntimes.upgrade(projectId: self.projectId, locationId: self.locationId, notebookRuntimeId: self.notebookRuntimeId, request)
    }
}
