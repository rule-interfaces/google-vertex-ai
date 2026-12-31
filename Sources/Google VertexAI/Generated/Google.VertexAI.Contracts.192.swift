public import Coder
public import Google_Protocol_Buffers
public import Google_VertexAI_Calls_1
import Google_VertexAI_Contracts_8
public import Google_VertexAI_Types_2

extension Google.VertexAI.Path.ReasoningEngine {
    public struct Operation: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let reasoningEngineId: String
        package let operationId: String
    }
}

extension Google.VertexAI.Path.ReasoningEngine {
    public func operation(_ operationId: String) -> Google.VertexAI.Path.ReasoningEngine.Operation { .init(contract: contract, reasoningEngineId: reasoningEngineId, operationId: operationId) }
}

extension Google.VertexAI.Path.ReasoningEngine.Operation {
    public func cancel() async throws(Google.VertexAI.Failure) { try await self.contract.reasoningEngines.operations.cancel(reasoningEngineId: self.reasoningEngineId, operationId: self.operationId) }

    public func get(fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.reasoningEngines.operations.get(
            reasoningEngineId: self.reasoningEngineId,
            operationId: self.operationId,
            GoogleVertexAIContracts8.ReasoningEngines.Operations.Request.GetQuery(fields: fields)
        )
    }

    public func delete() async throws(Google.VertexAI.Failure) { try await self.contract.reasoningEngines.operations.delete(reasoningEngineId: self.reasoningEngineId, operationId: self.operationId) }

    public func wait(timeout: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil, fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.reasoningEngines.operations.wait(
            reasoningEngineId: self.reasoningEngineId,
            operationId: self.operationId,
            GoogleVertexAIContracts8.ReasoningEngines.Operations.Request.WaitQuery(timeout: timeout, fields: fields)
        )
    }
}
