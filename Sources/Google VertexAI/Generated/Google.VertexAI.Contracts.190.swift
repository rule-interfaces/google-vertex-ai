public import Google_VertexAI_Calls_1
import Google_VertexAI_Contracts_8

extension Google.VertexAI.Path.ReasoningEngine.Memory {
    public struct Operations: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let reasoningEngineId: String
        package let memoryId: String
    }
}

extension Google.VertexAI.Path.ReasoningEngine.Memory {
    public var operations: Google.VertexAI.Path.ReasoningEngine.Memory.Operations { .init(contract: contract, reasoningEngineId: reasoningEngineId, memoryId: memoryId) }
}

extension Google.VertexAI.Path.ReasoningEngine.Memory.Operations {
    public func list(
        filter: String? = nil,
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        returnPartialSuccess: Bool? = nil,
        fields: String? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningListOperationsResponse {
        try await self.contract.reasoningEngines.memories.operations.list(
            reasoningEngineId: self.reasoningEngineId,
            memoryId: self.memoryId,
            GoogleVertexAIContracts8.ReasoningEngines.Memories.Operations.Request.ListQuery(
                filter: filter,
                pageSize: pageSize,
                pageToken: pageToken,
                returnPartialSuccess: returnPartialSuccess,
                fields: fields
            )
        )
    }
}
