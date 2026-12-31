public import Google_VertexAI_Calls_1

extension Google.VertexAI.Path {
    public struct MemoryBank: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let memoryBankId: String
    }
}

extension Google.VertexAI.Path {
    public func memoryBank(_ memoryBankId: String) -> Google.VertexAI.Path.MemoryBank { .init(contract: contract, memoryBankId: memoryBankId) }
}
