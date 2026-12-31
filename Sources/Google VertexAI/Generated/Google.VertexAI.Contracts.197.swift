public import Google_VertexAI_Calls_1
import Google_VertexAI_Contracts_8
public import Google_VertexAI_Types_2

extension Google.VertexAI.Path.ReasoningEngine {
    public struct SandboxEnvironmentTemplate: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let reasoningEngineId: String
        package let sandboxEnvironmentTemplateId: String
    }
}

extension Google.VertexAI.Path.ReasoningEngine {
    public func sandboxEnvironmentTemplate(_ sandboxEnvironmentTemplateId: String) -> Google.VertexAI.Path.ReasoningEngine.SandboxEnvironmentTemplate {
        .init(contract: contract, reasoningEngineId: reasoningEngineId, sandboxEnvironmentTemplateId: sandboxEnvironmentTemplateId)
    }
}

extension Google.VertexAI.Path.ReasoningEngine.SandboxEnvironmentTemplate {
    public func get(fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1SandboxEnvironmentTemplate {
        try await self.contract.reasoningEngines.sandboxEnvironmentTemplates.get(
            reasoningEngineId: self.reasoningEngineId,
            sandboxEnvironmentTemplateId: self.sandboxEnvironmentTemplateId,
            GoogleVertexAIContracts8.ReasoningEngines.SandboxEnvironmentTemplates.Request.GetQuery(fields: fields)
        )
    }

    public func delete(fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.reasoningEngines.sandboxEnvironmentTemplates.delete(
            reasoningEngineId: self.reasoningEngineId,
            sandboxEnvironmentTemplateId: self.sandboxEnvironmentTemplateId,
            GoogleVertexAIContracts8.ReasoningEngines.SandboxEnvironmentTemplates.Request.DeleteQuery(fields: fields)
        )
    }
}
