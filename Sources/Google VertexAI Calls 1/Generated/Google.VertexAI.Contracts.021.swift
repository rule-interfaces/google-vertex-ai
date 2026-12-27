public import Google_VertexAI_Contracts_8
public import Google_VertexAI_Types
public import Google_VertexAI_Types_2
public import Google_VertexAI_Types_3

extension Google.VertexAI.Path {
    public struct ReasoningEngines: Sendable {
        package let contract: GoogleVertexAIContracts.API
    }
}

extension Google.VertexAI.Path {
    public var reasoningEngines: Google.VertexAI.Path.ReasoningEngines { .init(contract: contract) }
}

extension Google.VertexAI.Path.ReasoningEngines {
    public func list(
        filter: String? = nil,
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        parent: String? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ListReasoningEnginesResponse {
        try await self.contract.reasoningEngines.list(GoogleVertexAIContracts8.ReasoningEngines.Request.ListQuery(filter: filter, pageSize: pageSize, pageToken: pageToken, parent: parent))
    }

    public func create(
        _ query: GoogleVertexAIContracts8.ReasoningEngines.Request.CreateQuery,
        _ request: GoogleVertexAIContracts8.ReasoningEngines.Request.Create
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.reasoningEngines.create(query, request)
    }
}
