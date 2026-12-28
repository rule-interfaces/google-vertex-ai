public import Coder
public import Google_VertexAI_Calls_1
public import Google_VertexAI_Contracts_3
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types
public import Google_VertexAI_Types_2

extension Google.VertexAI.Path.Project.Location.MemoryBank {
    public struct Memory: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let memoryBankId: String
        package let memoryId: String
    }
}

extension Google.VertexAI.Path.Project.Location.MemoryBank {
    public func memory(_ memoryId: String) -> Google.VertexAI.Path.Project.Location.MemoryBank.Memory {
        .init(contract: contract, projectId: projectId, locationId: locationId, memoryBankId: memoryBankId, memoryId: memoryId)
    }
}

extension Google.VertexAI.Path.Project.Location.MemoryBank.Memory {
    public func get() async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1Memory {
        try await self.contract.projects.locations.memoryBanks.memories.get(projectId: self.projectId, locationId: self.locationId, memoryBankId: self.memoryBankId, memoryId: self.memoryId)
    }

    public func update(
        _ query: GoogleVertexAIContracts3.Projects.Locations.MemoryBanks.Memories.Request.UpdateQuery,
        _ request: GoogleVertexAIContracts3.Projects.Locations.MemoryBanks.Memories.Request.Update
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.memoryBanks.memories.update(
            projectId: self.projectId,
            locationId: self.locationId,
            memoryBankId: self.memoryBankId,
            memoryId: self.memoryId,
            query,
            request
        )
    }

    public func delete() async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.memoryBanks.memories.delete(projectId: self.projectId, locationId: self.locationId, memoryBankId: self.memoryBankId, memoryId: self.memoryId)
    }

    public func rollback(targetRevisionId: Coder::Coder.Text<Int64>) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.memoryBanks.memories.rollback(
            projectId: self.projectId,
            locationId: self.locationId,
            memoryBankId: self.memoryBankId,
            memoryId: self.memoryId,
            GoogleVertexAIContracts3.Projects.Locations.MemoryBanks.Memories.Request.Rollback(targetRevisionId: targetRevisionId)
        )
    }
}
