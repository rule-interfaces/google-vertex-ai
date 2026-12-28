public import Google_VertexAI_Calls_1

extension Google.VertexAI.Path.Project.Location.ReasoningEngine {
    public struct RuntimeRevisions: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let reasoningEngineId: String
    }
}

extension Google.VertexAI.Path.Project.Location.ReasoningEngine {
    public var runtimeRevisions: Google.VertexAI.Path.Project.Location.ReasoningEngine.RuntimeRevisions {
        .init(contract: contract, projectId: projectId, locationId: locationId, reasoningEngineId: reasoningEngineId)
    }
}
