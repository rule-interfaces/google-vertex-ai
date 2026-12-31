public import Coder
public import Google_Protocol_Buffers
public import Google_VertexAI_Calls_1
import Google_VertexAI_Contracts_7
public import Google_VertexAI_Types_2

extension Google.VertexAI.Path.Index {
    public struct Operation: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let indexId: String
        package let operationId: String
    }
}

extension Google.VertexAI.Path.Index {
    public func operation(_ operationId: String) -> Google.VertexAI.Path.Index.Operation { .init(contract: contract, indexId: indexId, operationId: operationId) }
}

extension Google.VertexAI.Path.Index.Operation {
    public func cancel() async throws(Google.VertexAI.Failure) { try await self.contract.indexes.operations.cancel(indexId: self.indexId, operationId: self.operationId) }

    public func get(fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.indexes.operations.get(indexId: self.indexId, operationId: self.operationId, GoogleVertexAIContracts7.Indexes.Operations.Request.GetQuery(fields: fields))
    }

    public func delete() async throws(Google.VertexAI.Failure) { try await self.contract.indexes.operations.delete(indexId: self.indexId, operationId: self.operationId) }

    public func wait(timeout: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil, fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.indexes.operations.wait(
            indexId: self.indexId,
            operationId: self.operationId,
            GoogleVertexAIContracts7.Indexes.Operations.Request.WaitQuery(timeout: timeout, fields: fields)
        )
    }
}
