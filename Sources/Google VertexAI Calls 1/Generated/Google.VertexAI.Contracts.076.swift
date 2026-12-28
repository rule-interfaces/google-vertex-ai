public import Coder
public import Google_Protocol_Buffers
import Google_VertexAI_Contracts_4
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types
public import Google_VertexAI_Types_2

extension Google.VertexAI.Path.Project.Location {
    public struct NotebookRuntimes: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
    }
}

extension Google.VertexAI.Path.Project.Location {
    public var notebookRuntimes: Google.VertexAI.Path.Project.Location.NotebookRuntimes { .init(contract: contract, projectId: projectId, locationId: locationId) }
}

extension Google.VertexAI.Path.Project.Location.NotebookRuntimes {
    public func assign(
        notebookRuntime: Google.VertexAI.GoogleCloudAiplatformV1NotebookRuntime,
        notebookRuntimeTemplate: String,
        notebookRuntimeId: String? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.notebookRuntimes.assign(
            projectId: self.projectId,
            locationId: self.locationId,
            Self.assignRequest(notebookRuntime: notebookRuntime, notebookRuntimeTemplate: notebookRuntimeTemplate, notebookRuntimeId: notebookRuntimeId)
        )
    }

    @inline(never)
    private static func assignRequest(
        notebookRuntime: Google.VertexAI.GoogleCloudAiplatformV1NotebookRuntime,
        notebookRuntimeTemplate: String,
        notebookRuntimeId: String? = nil
    ) -> GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimes.Request.Assign {
        GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimes.Request.Assign(
            notebookRuntime: notebookRuntime,
            notebookRuntimeTemplate: notebookRuntimeTemplate,
            notebookRuntimeId: notebookRuntimeId
        )
    }

    public func list(
        filter: String? = nil,
        orderBy: String? = nil,
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        readMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ListNotebookRuntimesResponse {
        try await self.contract.projects.locations.notebookRuntimes.list(
            projectId: self.projectId,
            locationId: self.locationId,
            GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimes.Request.ListQuery(filter: filter, orderBy: orderBy, pageSize: pageSize, pageToken: pageToken, readMask: readMask)
        )
    }
}
