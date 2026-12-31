public import Google_VertexAI_Calls_1
import Google_VertexAI_Contracts_7

extension Google.VertexAI.Path.Model.Evaluation {
    public struct Operations: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let modelId: String
        package let evaluationId: String
    }
}

extension Google.VertexAI.Path.Model.Evaluation {
    public var operations: Google.VertexAI.Path.Model.Evaluation.Operations { .init(contract: contract, modelId: modelId, evaluationId: evaluationId) }
}

extension Google.VertexAI.Path.Model.Evaluation.Operations {
    public func list(
        filter: String? = nil,
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        returnPartialSuccess: Bool? = nil,
        fields: String? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningListOperationsResponse {
        try await self.contract.models.evaluations.operations.list(
            modelId: self.modelId,
            evaluationId: self.evaluationId,
            GoogleVertexAIContracts7.Models.Evaluations.Operations.Request.ListQuery(
                filter: filter,
                pageSize: pageSize,
                pageToken: pageToken,
                returnPartialSuccess: returnPartialSuccess,
                fields: fields
            )
        )
    }
}
