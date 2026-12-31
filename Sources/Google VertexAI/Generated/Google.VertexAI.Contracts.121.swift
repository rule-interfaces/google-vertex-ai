public import Google_VertexAI_Calls_1
import Google_VertexAI_Contracts_7

extension Google.VertexAI.Path.MemoryBank.Memory {
    public struct Operations: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let memoryBankId: String
        package let memoryId: String
    }
}

extension Google.VertexAI.Path.MemoryBank.Memory {
    public var operations: Google.VertexAI.Path.MemoryBank.Memory.Operations { .init(contract: contract, memoryBankId: memoryBankId, memoryId: memoryId) }
}

extension Google.VertexAI.Path.MemoryBank.Memory.Operations {
    public func list(
        filter: String? = nil,
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        returnPartialSuccess: Bool? = nil,
        fields: String? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningListOperationsResponse {
        try await self.contract.memoryBanks.memories.operations.list(
            memoryBankId: self.memoryBankId,
            memoryId: self.memoryId,
            GoogleVertexAIContracts7.MemoryBanks.Memories.Operations.Request.ListQuery(
                filter: filter,
                pageSize: pageSize,
                pageToken: pageToken,
                returnPartialSuccess: returnPartialSuccess,
                fields: fields
            )
        )
    }
}
