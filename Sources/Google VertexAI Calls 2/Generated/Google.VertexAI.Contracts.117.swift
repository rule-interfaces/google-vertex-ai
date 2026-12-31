public import Google_VertexAI_Calls_1
import Google_VertexAI_Contracts_5
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types_2

extension Google.VertexAI.Path.Project.Location.ReasoningEngine.Memory {
    public struct Revision: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let reasoningEngineId: String
        package let memoryId: String
        package let revisionId: String
    }
}

extension Google.VertexAI.Path.Project.Location.ReasoningEngine.Memory {
    public func revision(_ revisionId: String) -> Google.VertexAI.Path.Project.Location.ReasoningEngine.Memory.Revision {
        .init(contract: contract, projectId: projectId, locationId: locationId, reasoningEngineId: reasoningEngineId, memoryId: memoryId, revisionId: revisionId)
    }
}

extension Google.VertexAI.Path.Project.Location.ReasoningEngine.Memory.Revision {
    public func get(fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1MemoryRevision {
        try await self.contract.projects.locations.reasoningEngines.memories.revisions.get(
            projectId: self.projectId,
            locationId: self.locationId,
            reasoningEngineId: self.reasoningEngineId,
            memoryId: self.memoryId,
            revisionId: self.revisionId,
            GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Memories.Revisions.Request.GetQuery(fields: fields)
        )
    }
}
