public import Coder
public import Google_Protocol_Buffers
public import Google_VertexAI_Calls_1
import Google_VertexAI_Contracts_4
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types_2

extension Google.VertexAI.Path.Project.Location.NotebookRuntime {
    public struct Operation: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let notebookRuntimeId: String
        package let operationId: String
    }
}

extension Google.VertexAI.Path.Project.Location.NotebookRuntime {
    public func operation(_ operationId: String) -> Google.VertexAI.Path.Project.Location.NotebookRuntime.Operation {
        .init(contract: contract, projectId: projectId, locationId: locationId, notebookRuntimeId: notebookRuntimeId, operationId: operationId)
    }
}

extension Google.VertexAI.Path.Project.Location.NotebookRuntime.Operation {
    public func cancel() async throws(Google.VertexAI.Failure) {
        try await self.contract.projects.locations.notebookRuntimes.operations.cancel(
            projectId: self.projectId,
            locationId: self.locationId,
            notebookRuntimeId: self.notebookRuntimeId,
            operationId: self.operationId
        )
    }

    public func get(fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.notebookRuntimes.operations.get(
            projectId: self.projectId,
            locationId: self.locationId,
            notebookRuntimeId: self.notebookRuntimeId,
            operationId: self.operationId,
            GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimes.Operations.Request.GetQuery(fields: fields)
        )
    }

    public func delete() async throws(Google.VertexAI.Failure) {
        try await self.contract.projects.locations.notebookRuntimes.operations.delete(
            projectId: self.projectId,
            locationId: self.locationId,
            notebookRuntimeId: self.notebookRuntimeId,
            operationId: self.operationId
        )
    }

    public func wait(timeout: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil, fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.notebookRuntimes.operations.wait(
            projectId: self.projectId,
            locationId: self.locationId,
            notebookRuntimeId: self.notebookRuntimeId,
            operationId: self.operationId,
            GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimes.Operations.Request.WaitQuery(timeout: timeout, fields: fields)
        )
    }
}
