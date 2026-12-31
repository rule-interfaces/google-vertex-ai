public import Google_VertexAI_Calls_1
import Google_VertexAI_Contracts_8
public import Google_VertexAI_Types_2

extension Google.VertexAI.Path.ReasoningEngine {
    public struct SandboxEnvironmentSnapshots: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let reasoningEngineId: String
    }
}

extension Google.VertexAI.Path.ReasoningEngine {
    public var sandboxEnvironmentSnapshots: Google.VertexAI.Path.ReasoningEngine.SandboxEnvironmentSnapshots { .init(contract: contract, reasoningEngineId: reasoningEngineId) }
}

extension Google.VertexAI.Path.ReasoningEngine.SandboxEnvironmentSnapshots {
    public func list(
        filter: String? = nil,
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        fields: String? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ListSandboxEnvironmentSnapshotsResponse {
        try await self.contract.reasoningEngines.sandboxEnvironmentSnapshots.list(
            reasoningEngineId: self.reasoningEngineId,
            GoogleVertexAIContracts8.ReasoningEngines.SandboxEnvironmentSnapshots.Request.ListQuery(filter: filter, pageSize: pageSize, pageToken: pageToken, fields: fields)
        )
    }
}
