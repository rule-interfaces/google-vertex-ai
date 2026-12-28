public import Coder
public import Google_VertexAI_Calls_1
public import Google_VertexAI_Contracts_5
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types
public import Google_VertexAI_Types_2

extension Google.VertexAI.Path.Project.Location.ReasoningEngine {
    public struct Memory: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let reasoningEngineId: String
        package let memoryId: String
    }
}

extension Google.VertexAI.Path.Project.Location.ReasoningEngine {
    public func memory(_ memoryId: String) -> Google.VertexAI.Path.Project.Location.ReasoningEngine.Memory {
        .init(contract: contract, projectId: projectId, locationId: locationId, reasoningEngineId: reasoningEngineId, memoryId: memoryId)
    }
}

extension Google.VertexAI.Path.Project.Location.ReasoningEngine.Memory {
    public func get() async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1Memory {
        try await self.contract.projects.locations.reasoningEngines.memories.get(
            projectId: self.projectId,
            locationId: self.locationId,
            reasoningEngineId: self.reasoningEngineId,
            memoryId: self.memoryId
        )
    }

    public func update(
        _ query: GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Memories.Request.UpdateQuery,
        _ request: GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Memories.Request.Update
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.reasoningEngines.memories.update(
            projectId: self.projectId,
            locationId: self.locationId,
            reasoningEngineId: self.reasoningEngineId,
            memoryId: self.memoryId,
            query,
            request
        )
    }

    public func delete() async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.reasoningEngines.memories.delete(
            projectId: self.projectId,
            locationId: self.locationId,
            reasoningEngineId: self.reasoningEngineId,
            memoryId: self.memoryId
        )
    }

    public func rollback(targetRevisionId: Coder::Coder.Text<Int64>) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.reasoningEngines.memories.rollback(
            projectId: self.projectId,
            locationId: self.locationId,
            reasoningEngineId: self.reasoningEngineId,
            memoryId: self.memoryId,
            GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Memories.Request.Rollback(targetRevisionId: targetRevisionId)
        )
    }
}
