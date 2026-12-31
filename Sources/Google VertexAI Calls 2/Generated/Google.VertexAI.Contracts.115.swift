public import Google_VertexAI_Calls_1
import Google_VertexAI_Contracts_5
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types_2

extension Google.VertexAI.Path.Project.Location.ReasoningEngine.Memory {
    public struct Revisions: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let reasoningEngineId: String
        package let memoryId: String
    }
}

extension Google.VertexAI.Path.Project.Location.ReasoningEngine.Memory {
    public var revisions: Google.VertexAI.Path.Project.Location.ReasoningEngine.Memory.Revisions {
        .init(contract: contract, projectId: projectId, locationId: locationId, reasoningEngineId: reasoningEngineId, memoryId: memoryId)
    }
}

extension Google.VertexAI.Path.Project.Location.ReasoningEngine.Memory.Revisions {
    public func list(
        filter: String? = nil,
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        fields: String? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ListMemoryRevisionsResponse {
        try await self.contract.projects.locations.reasoningEngines.memories.revisions.list(
            projectId: self.projectId,
            locationId: self.locationId,
            reasoningEngineId: self.reasoningEngineId,
            memoryId: self.memoryId,
            GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Memories.Revisions.Request.ListQuery(filter: filter, pageSize: pageSize, pageToken: pageToken, fields: fields)
        )
    }
}
