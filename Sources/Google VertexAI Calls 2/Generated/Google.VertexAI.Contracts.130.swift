public import Google_VertexAI_Calls_1

extension Google.VertexAI.Path.Project.Location.ReasoningEngine.SandboxEnvironmentTemplate {
    public struct Operations: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let reasoningEngineId: String
        package let sandboxEnvironmentTemplateId: String
    }
}

extension Google.VertexAI.Path.Project.Location.ReasoningEngine.SandboxEnvironmentTemplate {
    public var operations: Google.VertexAI.Path.Project.Location.ReasoningEngine.SandboxEnvironmentTemplate.Operations {
        .init(contract: contract, projectId: projectId, locationId: locationId, reasoningEngineId: reasoningEngineId, sandboxEnvironmentTemplateId: sandboxEnvironmentTemplateId)
    }
}
