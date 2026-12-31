public import Coder
public import Google_Protocol_Buffers
import Google_VertexAI_Contracts_7
public import Google_VertexAI_Types
public import Google_VertexAI_Types_2

extension Google.VertexAI.Path.RagEngineConfig {
    public struct Operation: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let operationId: String
    }
}

extension Google.VertexAI.Path.RagEngineConfig {
    public func operation(_ operationId: String) -> Google.VertexAI.Path.RagEngineConfig.Operation { .init(contract: contract, operationId: operationId) }
}

extension Google.VertexAI.Path.RagEngineConfig.Operation {
    public func cancel() async throws(Google.VertexAI.Failure) { try await self.contract.ragEngineConfig.operations.cancel(operationId: self.operationId) }

    public func get(fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.ragEngineConfig.operations.get(operationId: self.operationId, GoogleVertexAIContracts7.RagEngineConfig.Operations.Request.GetQuery(fields: fields))
    }

    public func delete() async throws(Google.VertexAI.Failure) { try await self.contract.ragEngineConfig.operations.delete(operationId: self.operationId) }

    public func wait(timeout: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil, fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.ragEngineConfig.operations.wait(operationId: self.operationId, GoogleVertexAIContracts7.RagEngineConfig.Operations.Request.WaitQuery(timeout: timeout, fields: fields))
    }
}
