public import Coder
public import Google_Protocol_Buffers
public import Google_VertexAI_Calls_1
import Google_VertexAI_Contracts_5
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types_2

extension Google.VertexAI.Path.Project.Location.ReasoningEngine.SandboxEnvironmentTemplate {
    public struct Operation: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let reasoningEngineId: String
        package let sandboxEnvironmentTemplateId: String
        package let operationId: String
    }
}

extension Google.VertexAI.Path.Project.Location.ReasoningEngine.SandboxEnvironmentTemplate {
    public func operation(_ operationId: String) -> Google.VertexAI.Path.Project.Location.ReasoningEngine.SandboxEnvironmentTemplate.Operation {
        .init(
            contract: contract,
            projectId: projectId,
            locationId: locationId,
            reasoningEngineId: reasoningEngineId,
            sandboxEnvironmentTemplateId: sandboxEnvironmentTemplateId,
            operationId: operationId
        )
    }
}

extension Google.VertexAI.Path.Project.Location.ReasoningEngine.SandboxEnvironmentTemplate.Operation {
    public func cancel() async throws(Google.VertexAI.Failure) {
        try await self.contract.projects.locations.reasoningEngines.sandboxEnvironmentTemplates.operations.cancel(
            projectId: self.projectId,
            locationId: self.locationId,
            reasoningEngineId: self.reasoningEngineId,
            sandboxEnvironmentTemplateId: self.sandboxEnvironmentTemplateId,
            operationId: self.operationId
        )
    }

    public func get(fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.reasoningEngines.sandboxEnvironmentTemplates.operations.get(
            projectId: self.projectId,
            locationId: self.locationId,
            reasoningEngineId: self.reasoningEngineId,
            sandboxEnvironmentTemplateId: self.sandboxEnvironmentTemplateId,
            operationId: self.operationId,
            GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironmentTemplates.Operations.Request.GetQuery(fields: fields)
        )
    }

    public func delete() async throws(Google.VertexAI.Failure) {
        try await self.contract.projects.locations.reasoningEngines.sandboxEnvironmentTemplates.operations.delete(
            projectId: self.projectId,
            locationId: self.locationId,
            reasoningEngineId: self.reasoningEngineId,
            sandboxEnvironmentTemplateId: self.sandboxEnvironmentTemplateId,
            operationId: self.operationId
        )
    }

    public func wait(timeout: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil, fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.reasoningEngines.sandboxEnvironmentTemplates.operations.wait(
            projectId: self.projectId,
            locationId: self.locationId,
            reasoningEngineId: self.reasoningEngineId,
            sandboxEnvironmentTemplateId: self.sandboxEnvironmentTemplateId,
            operationId: self.operationId,
            GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironmentTemplates.Operations.Request.WaitQuery(timeout: timeout, fields: fields)
        )
    }
}
