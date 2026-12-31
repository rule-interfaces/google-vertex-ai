public import Google_VertexAI_Calls_1
import Google_VertexAI_Contracts_3
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types_2

extension Google.VertexAI.Path.Project.Location.MemoryBank.Memory {
    public struct Revisions: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let memoryBankId: String
        package let memoryId: String
    }
}

extension Google.VertexAI.Path.Project.Location.MemoryBank.Memory {
    public var revisions: Google.VertexAI.Path.Project.Location.MemoryBank.Memory.Revisions {
        .init(contract: contract, projectId: projectId, locationId: locationId, memoryBankId: memoryBankId, memoryId: memoryId)
    }
}

extension Google.VertexAI.Path.Project.Location.MemoryBank.Memory.Revisions {
    public func list(
        filter: String? = nil,
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        fields: String? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ListMemoryRevisionsResponse {
        try await self.contract.projects.locations.memoryBanks.memories.revisions.list(
            projectId: self.projectId,
            locationId: self.locationId,
            memoryBankId: self.memoryBankId,
            memoryId: self.memoryId,
            GoogleVertexAIContracts3.Projects.Locations.MemoryBanks.Memories.Revisions.Request.ListQuery(filter: filter, pageSize: pageSize, pageToken: pageToken, fields: fields)
        )
    }
}
