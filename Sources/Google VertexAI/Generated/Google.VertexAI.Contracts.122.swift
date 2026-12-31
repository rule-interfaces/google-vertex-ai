public import Coder
public import Google_Protocol_Buffers
public import Google_VertexAI_Calls_1
import Google_VertexAI_Contracts_7
public import Google_VertexAI_Types_2

extension Google.VertexAI.Path.MemoryBank.Memory {
    public struct Operation: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let memoryBankId: String
        package let memoryId: String
        package let operationId: String
    }
}

extension Google.VertexAI.Path.MemoryBank.Memory {
    public func operation(_ operationId: String) -> Google.VertexAI.Path.MemoryBank.Memory.Operation {
        .init(contract: contract, memoryBankId: memoryBankId, memoryId: memoryId, operationId: operationId)
    }
}

extension Google.VertexAI.Path.MemoryBank.Memory.Operation {
    public func cancel() async throws(Google.VertexAI.Failure) {
        try await self.contract.memoryBanks.memories.operations.cancel(memoryBankId: self.memoryBankId, memoryId: self.memoryId, operationId: self.operationId)
    }

    public func get(fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.memoryBanks.memories.operations.get(
            memoryBankId: self.memoryBankId,
            memoryId: self.memoryId,
            operationId: self.operationId,
            GoogleVertexAIContracts7.MemoryBanks.Memories.Operations.Request.GetQuery(fields: fields)
        )
    }

    public func delete() async throws(Google.VertexAI.Failure) {
        try await self.contract.memoryBanks.memories.operations.delete(memoryBankId: self.memoryBankId, memoryId: self.memoryId, operationId: self.operationId)
    }

    public func wait(timeout: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil, fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.memoryBanks.memories.operations.wait(
            memoryBankId: self.memoryBankId,
            memoryId: self.memoryId,
            operationId: self.operationId,
            GoogleVertexAIContracts7.MemoryBanks.Memories.Operations.Request.WaitQuery(timeout: timeout, fields: fields)
        )
    }
}
