public import Coder
public import Google_Protocol_Buffers
public import Google_VertexAI_Calls_1
import Google_VertexAI_Contracts_8
public import Google_VertexAI_Types_2

extension Google.VertexAI.Path.ReasoningEngine.SandboxEnvironmentTemplate {
    public struct Operation: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let reasoningEngineId: String
        package let sandboxEnvironmentTemplateId: String
        package let operationId: String
    }
}

extension Google.VertexAI.Path.ReasoningEngine.SandboxEnvironmentTemplate {
    public func operation(_ operationId: String) -> Google.VertexAI.Path.ReasoningEngine.SandboxEnvironmentTemplate.Operation {
        .init(contract: contract, reasoningEngineId: reasoningEngineId, sandboxEnvironmentTemplateId: sandboxEnvironmentTemplateId, operationId: operationId)
    }
}

extension Google.VertexAI.Path.ReasoningEngine.SandboxEnvironmentTemplate.Operation {
    public func cancel() async throws(Google.VertexAI.Failure) {
        try await self.contract.reasoningEngines.sandboxEnvironmentTemplates.operations.cancel(
            reasoningEngineId: self.reasoningEngineId,
            sandboxEnvironmentTemplateId: self.sandboxEnvironmentTemplateId,
            operationId: self.operationId
        )
    }

    public func get(fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.reasoningEngines.sandboxEnvironmentTemplates.operations.get(
            reasoningEngineId: self.reasoningEngineId,
            sandboxEnvironmentTemplateId: self.sandboxEnvironmentTemplateId,
            operationId: self.operationId,
            GoogleVertexAIContracts8.ReasoningEngines.SandboxEnvironmentTemplates.Operations.Request.GetQuery(fields: fields)
        )
    }

    public func delete() async throws(Google.VertexAI.Failure) {
        try await self.contract.reasoningEngines.sandboxEnvironmentTemplates.operations.delete(
            reasoningEngineId: self.reasoningEngineId,
            sandboxEnvironmentTemplateId: self.sandboxEnvironmentTemplateId,
            operationId: self.operationId
        )
    }

    public func wait(timeout: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil, fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.reasoningEngines.sandboxEnvironmentTemplates.operations.wait(
            reasoningEngineId: self.reasoningEngineId,
            sandboxEnvironmentTemplateId: self.sandboxEnvironmentTemplateId,
            operationId: self.operationId,
            GoogleVertexAIContracts8.ReasoningEngines.SandboxEnvironmentTemplates.Operations.Request.WaitQuery(timeout: timeout, fields: fields)
        )
    }
}
