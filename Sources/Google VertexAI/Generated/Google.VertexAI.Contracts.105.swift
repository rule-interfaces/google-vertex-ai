public import Google_VertexAI_Calls_1

extension Google.VertexAI.Path.MemoryBank {
    public struct Memories: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let memoryBankId: String
    }
}

extension Google.VertexAI.Path.MemoryBank {
    public var memories: Google.VertexAI.Path.MemoryBank.Memories { .init(contract: contract, memoryBankId: memoryBankId) }
}
