public import Google_VertexAI_Calls_1
import Google_VertexAI_Contracts_7
public import Google_VertexAI_Types
public import Google_VertexAI_Types_3

extension Google.VertexAI.Path.MemoryBank {
    public struct Operations: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let memoryBankId: String
    }
}

extension Google.VertexAI.Path.MemoryBank {
    public var operations: Google.VertexAI.Path.MemoryBank.Operations { .init(contract: contract, memoryBankId: memoryBankId) }
}

extension Google.VertexAI.Path.MemoryBank.Operations {
    public func list(
        filter: String? = nil,
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        returnPartialSuccess: Bool? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningListOperationsResponse {
        try await self.contract.memoryBanks.operations.list(
            memoryBankId: self.memoryBankId,
            GoogleVertexAIContracts7.MemoryBanks.Operations.Request.ListQuery(filter: filter, pageSize: pageSize, pageToken: pageToken, returnPartialSuccess: returnPartialSuccess)
        )
    }
}
