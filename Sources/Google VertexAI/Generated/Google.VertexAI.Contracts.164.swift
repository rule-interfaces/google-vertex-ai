public import Coder
public import Google_Protocol_Buffers
public import Google_VertexAI_Calls_1
import Google_VertexAI_Contracts_7
public import Google_VertexAI_Types_2

extension Google.VertexAI.Path {
    public struct Operation: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let operationId: String
    }
}

extension Google.VertexAI.Path {
    public func operation(_ operationId: String) -> Google.VertexAI.Path.Operation { .init(contract: contract, operationId: operationId) }
}

extension Google.VertexAI.Path.Operation {
    public func cancel() async throws(Google.VertexAI.Failure) { try await self.contract.operations.cancel(operationId: self.operationId) }

    public func get(fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.operations.get(operationId: self.operationId, GoogleVertexAIContracts7.Operations.Request.GetQuery(fields: fields))
    }

    public func delete() async throws(Google.VertexAI.Failure) { try await self.contract.operations.delete(operationId: self.operationId) }

    public func wait(timeout: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil, fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.operations.wait(operationId: self.operationId, GoogleVertexAIContracts7.Operations.Request.WaitQuery(timeout: timeout, fields: fields))
    }
}
