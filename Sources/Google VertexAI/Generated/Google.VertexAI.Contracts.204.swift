public import Google_VertexAI_Calls_1
import Google_VertexAI_Contracts_8

extension Google.VertexAI.Path.ReasoningEngine.Session {
    public struct Operations: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let reasoningEngineId: String
        package let sessionId: String
    }
}

extension Google.VertexAI.Path.ReasoningEngine.Session {
    public var operations: Google.VertexAI.Path.ReasoningEngine.Session.Operations { .init(contract: contract, reasoningEngineId: reasoningEngineId, sessionId: sessionId) }
}

extension Google.VertexAI.Path.ReasoningEngine.Session.Operations {
    public func list(
        filter: String? = nil,
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        returnPartialSuccess: Bool? = nil,
        fields: String? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningListOperationsResponse {
        try await self.contract.reasoningEngines.sessions.operations.list(
            reasoningEngineId: self.reasoningEngineId,
            sessionId: self.sessionId,
            GoogleVertexAIContracts8.ReasoningEngines.Sessions.Operations.Request.ListQuery(
                filter: filter,
                pageSize: pageSize,
                pageToken: pageToken,
                returnPartialSuccess: returnPartialSuccess,
                fields: fields
            )
        )
    }
}
