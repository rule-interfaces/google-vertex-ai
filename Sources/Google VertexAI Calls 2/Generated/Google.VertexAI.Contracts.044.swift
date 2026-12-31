public import Google_VertexAI_Calls_1
import Google_VertexAI_Contracts_3
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types_2

extension Google.VertexAI.Path.Project.Location.MemoryBank.Memory {
    public struct Revision: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let memoryBankId: String
        package let memoryId: String
        package let revisionId: String
    }
}

extension Google.VertexAI.Path.Project.Location.MemoryBank.Memory {
    public func revision(_ revisionId: String) -> Google.VertexAI.Path.Project.Location.MemoryBank.Memory.Revision {
        .init(contract: contract, projectId: projectId, locationId: locationId, memoryBankId: memoryBankId, memoryId: memoryId, revisionId: revisionId)
    }
}

extension Google.VertexAI.Path.Project.Location.MemoryBank.Memory.Revision {
    public func get(fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1MemoryRevision {
        try await self.contract.projects.locations.memoryBanks.memories.revisions.get(
            projectId: self.projectId,
            locationId: self.locationId,
            memoryBankId: self.memoryBankId,
            memoryId: self.memoryId,
            revisionId: self.revisionId,
            GoogleVertexAIContracts3.Projects.Locations.MemoryBanks.Memories.Revisions.Request.GetQuery(fields: fields)
        )
    }
}
