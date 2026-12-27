public import Google_VertexAI_Calls_1
import Google_VertexAI_Contracts_7
public import Google_VertexAI_Types
public import Google_VertexAI_Types_3

extension Google.VertexAI.Path.OnlineEvaluator {
    public struct Operations: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let onlineEvaluatorId: String
    }
}

extension Google.VertexAI.Path.OnlineEvaluator {
    public var operations: Google.VertexAI.Path.OnlineEvaluator.Operations { .init(contract: contract, onlineEvaluatorId: onlineEvaluatorId) }
}

extension Google.VertexAI.Path.OnlineEvaluator.Operations {
    public func list(
        filter: String? = nil,
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        returnPartialSuccess: Bool? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningListOperationsResponse {
        try await self.contract.onlineEvaluators.operations.list(
            onlineEvaluatorId: self.onlineEvaluatorId,
            GoogleVertexAIContracts7.OnlineEvaluators.Operations.Request.ListQuery(filter: filter, pageSize: pageSize, pageToken: pageToken, returnPartialSuccess: returnPartialSuccess)
        )
    }
}
