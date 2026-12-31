public import Coder
public import Google_Protocol_Buffers
public import Google_VertexAI_Calls_1
import Google_VertexAI_Contracts_8
public import Google_VertexAI_Types_2

extension Google.VertexAI.Path.ReasoningEngine.Memory {
    public struct Operation: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let reasoningEngineId: String
        package let memoryId: String
        package let operationId: String
    }
}

extension Google.VertexAI.Path.ReasoningEngine.Memory {
    public func operation(_ operationId: String) -> Google.VertexAI.Path.ReasoningEngine.Memory.Operation {
        .init(contract: contract, reasoningEngineId: reasoningEngineId, memoryId: memoryId, operationId: operationId)
    }
}

extension Google.VertexAI.Path.ReasoningEngine.Memory.Operation {
    public func cancel() async throws(Google.VertexAI.Failure) {
        try await self.contract.reasoningEngines.memories.operations.cancel(reasoningEngineId: self.reasoningEngineId, memoryId: self.memoryId, operationId: self.operationId)
    }

    public func get(fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.reasoningEngines.memories.operations.get(
            reasoningEngineId: self.reasoningEngineId,
            memoryId: self.memoryId,
            operationId: self.operationId,
            GoogleVertexAIContracts8.ReasoningEngines.Memories.Operations.Request.GetQuery(fields: fields)
        )
    }

    public func delete() async throws(Google.VertexAI.Failure) {
        try await self.contract.reasoningEngines.memories.operations.delete(reasoningEngineId: self.reasoningEngineId, memoryId: self.memoryId, operationId: self.operationId)
    }

    public func wait(timeout: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil, fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.reasoningEngines.memories.operations.wait(
            reasoningEngineId: self.reasoningEngineId,
            memoryId: self.memoryId,
            operationId: self.operationId,
            GoogleVertexAIContracts8.ReasoningEngines.Memories.Operations.Request.WaitQuery(timeout: timeout, fields: fields)
        )
    }
}
