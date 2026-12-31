public import Coder
public import Google_Protocol_Buffers
public import Google_VertexAI_Calls_1
import Google_VertexAI_Contracts_7
public import Google_VertexAI_Types_2

extension Google.VertexAI.Path.OnlineEvaluator {
    public struct Operation: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let onlineEvaluatorId: String
        package let operationId: String
    }
}

extension Google.VertexAI.Path.OnlineEvaluator {
    public func operation(_ operationId: String) -> Google.VertexAI.Path.OnlineEvaluator.Operation { .init(contract: contract, onlineEvaluatorId: onlineEvaluatorId, operationId: operationId) }
}

extension Google.VertexAI.Path.OnlineEvaluator.Operation {
    public func cancel() async throws(Google.VertexAI.Failure) { try await self.contract.onlineEvaluators.operations.cancel(onlineEvaluatorId: self.onlineEvaluatorId, operationId: self.operationId) }

    public func get(fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.onlineEvaluators.operations.get(
            onlineEvaluatorId: self.onlineEvaluatorId,
            operationId: self.operationId,
            GoogleVertexAIContracts7.OnlineEvaluators.Operations.Request.GetQuery(fields: fields)
        )
    }

    public func delete() async throws(Google.VertexAI.Failure) { try await self.contract.onlineEvaluators.operations.delete(onlineEvaluatorId: self.onlineEvaluatorId, operationId: self.operationId) }

    public func wait(timeout: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil, fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.onlineEvaluators.operations.wait(
            onlineEvaluatorId: self.onlineEvaluatorId,
            operationId: self.operationId,
            GoogleVertexAIContracts7.OnlineEvaluators.Operations.Request.WaitQuery(timeout: timeout, fields: fields)
        )
    }
}
