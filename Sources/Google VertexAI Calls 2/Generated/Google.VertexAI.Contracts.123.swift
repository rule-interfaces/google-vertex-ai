public import Google_VertexAI_Calls_1
import Google_VertexAI_Contracts_5
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types_2

extension Google.VertexAI.Path.Project.Location.ReasoningEngine {
    public struct SandboxEnvironmentTemplate: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let reasoningEngineId: String
        package let sandboxEnvironmentTemplateId: String
    }
}

extension Google.VertexAI.Path.Project.Location.ReasoningEngine {
    public func sandboxEnvironmentTemplate(_ sandboxEnvironmentTemplateId: String) -> Google.VertexAI.Path.Project.Location.ReasoningEngine.SandboxEnvironmentTemplate {
        .init(contract: contract, projectId: projectId, locationId: locationId, reasoningEngineId: reasoningEngineId, sandboxEnvironmentTemplateId: sandboxEnvironmentTemplateId)
    }
}

extension Google.VertexAI.Path.Project.Location.ReasoningEngine.SandboxEnvironmentTemplate {
    public func get(fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1SandboxEnvironmentTemplate {
        try await self.contract.projects.locations.reasoningEngines.sandboxEnvironmentTemplates.get(
            projectId: self.projectId,
            locationId: self.locationId,
            reasoningEngineId: self.reasoningEngineId,
            sandboxEnvironmentTemplateId: self.sandboxEnvironmentTemplateId,
            GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironmentTemplates.Request.GetQuery(fields: fields)
        )
    }

    public func delete(fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.reasoningEngines.sandboxEnvironmentTemplates.delete(
            projectId: self.projectId,
            locationId: self.locationId,
            reasoningEngineId: self.reasoningEngineId,
            sandboxEnvironmentTemplateId: self.sandboxEnvironmentTemplateId,
            GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironmentTemplates.Request.DeleteQuery(fields: fields)
        )
    }
}
