public import Google_VertexAI_Calls_1
import Google_VertexAI_Contracts_3
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types
public import Google_VertexAI_Types_3

extension Google.VertexAI.Path.Project.Location.MemoryBank.Memory {
    public struct Operations: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let memoryBankId: String
        package let memoryId: String
    }
}

extension Google.VertexAI.Path.Project.Location.MemoryBank.Memory {
    public var operations: Google.VertexAI.Path.Project.Location.MemoryBank.Memory.Operations {
        .init(contract: contract, projectId: projectId, locationId: locationId, memoryBankId: memoryBankId, memoryId: memoryId)
    }
}

extension Google.VertexAI.Path.Project.Location.MemoryBank.Memory.Operations {
    public func list(
        filter: String? = nil,
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        returnPartialSuccess: Bool? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningListOperationsResponse {
        try await self.contract.projects.locations.memoryBanks.memories.operations.list(
            projectId: self.projectId,
            locationId: self.locationId,
            memoryBankId: self.memoryBankId,
            memoryId: self.memoryId,
            GoogleVertexAIContracts3.Projects.Locations.MemoryBanks.Memories.Operations.Request.ListQuery(
                filter: filter,
                pageSize: pageSize,
                pageToken: pageToken,
                returnPartialSuccess: returnPartialSuccess
            )
        )
    }
}
