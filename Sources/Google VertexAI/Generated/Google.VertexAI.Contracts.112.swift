public import Google_VertexAI_Calls_1

extension Google.VertexAI.Path.MemoryBank {
    public struct Memory: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let memoryBankId: String
        package let memoryId: String
    }
}

extension Google.VertexAI.Path.MemoryBank {
    public func memory(_ memoryId: String) -> Google.VertexAI.Path.MemoryBank.Memory { .init(contract: contract, memoryBankId: memoryBankId, memoryId: memoryId) }
}
