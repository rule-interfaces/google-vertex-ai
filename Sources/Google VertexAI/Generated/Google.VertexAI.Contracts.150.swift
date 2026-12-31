public import Coder
public import Google_Protocol_Buffers
public import Google_VertexAI_Calls_1
import Google_VertexAI_Contracts_7
public import Google_VertexAI_Types_2

extension Google.VertexAI.Path.Model.Evaluation {
    public struct Operation: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let modelId: String
        package let evaluationId: String
        package let operationId: String
    }
}

extension Google.VertexAI.Path.Model.Evaluation {
    public func operation(_ operationId: String) -> Google.VertexAI.Path.Model.Evaluation.Operation {
        .init(contract: contract, modelId: modelId, evaluationId: evaluationId, operationId: operationId)
    }
}

extension Google.VertexAI.Path.Model.Evaluation.Operation {
    public func cancel() async throws(Google.VertexAI.Failure) {
        try await self.contract.models.evaluations.operations.cancel(modelId: self.modelId, evaluationId: self.evaluationId, operationId: self.operationId)
    }

    public func get(fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.models.evaluations.operations.get(
            modelId: self.modelId,
            evaluationId: self.evaluationId,
            operationId: self.operationId,
            GoogleVertexAIContracts7.Models.Evaluations.Operations.Request.GetQuery(fields: fields)
        )
    }

    public func delete() async throws(Google.VertexAI.Failure) {
        try await self.contract.models.evaluations.operations.delete(modelId: self.modelId, evaluationId: self.evaluationId, operationId: self.operationId)
    }

    public func wait(timeout: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil, fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.models.evaluations.operations.wait(
            modelId: self.modelId,
            evaluationId: self.evaluationId,
            operationId: self.operationId,
            GoogleVertexAIContracts7.Models.Evaluations.Operations.Request.WaitQuery(timeout: timeout, fields: fields)
        )
    }
}
