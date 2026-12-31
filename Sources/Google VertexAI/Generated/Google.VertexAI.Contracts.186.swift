public import Coder
public import Google_VertexAI_Calls_1
public import Google_VertexAI_Contracts_8
public import Google_VertexAI_Types_2
public import IETF_RFC_3339

extension Google.VertexAI.Path.ReasoningEngine {
    public struct SandboxEnvironmentTemplates: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let reasoningEngineId: String
    }
}

extension Google.VertexAI.Path.ReasoningEngine {
    public var sandboxEnvironmentTemplates: Google.VertexAI.Path.ReasoningEngine.SandboxEnvironmentTemplates { .init(contract: contract, reasoningEngineId: reasoningEngineId) }
}

extension Google.VertexAI.Path.ReasoningEngine.SandboxEnvironmentTemplates {
    public func list(
        filter: String? = nil,
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        fields: String? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ListSandboxEnvironmentTemplatesResponse {
        try await self.contract.reasoningEngines.sandboxEnvironmentTemplates.list(
            reasoningEngineId: self.reasoningEngineId,
            GoogleVertexAIContracts8.ReasoningEngines.SandboxEnvironmentTemplates.Request.ListQuery(filter: filter, pageSize: pageSize, pageToken: pageToken, fields: fields)
        )
    }

    public func create(
        fields: String? = nil,
        createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        customContainerEnvironment: Google.VertexAI.GoogleCloudAiplatformV1SandboxEnvironmentTemplateCustomContainerEnvironment? = nil,
        defaultContainerEnvironment: Google.VertexAI.GoogleCloudAiplatformV1SandboxEnvironmentTemplateDefaultContainerEnvironment? = nil,
        displayName: String? = nil,
        egressControlConfig: Google.VertexAI.GoogleCloudAiplatformV1SandboxEnvironmentTemplateEgressControlConfig? = nil,
        ingressControlConfig: Google.VertexAI.GoogleCloudAiplatformV1PrivateServiceConnectConfig? = nil,
        name: String? = nil,
        state: GoogleVertexAIContracts8.ReasoningEngines.SandboxEnvironmentTemplates.Request.Create.State? = nil,
        updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.reasoningEngines.sandboxEnvironmentTemplates.create(
            reasoningEngineId: self.reasoningEngineId,
            GoogleVertexAIContracts8.ReasoningEngines.SandboxEnvironmentTemplates.Request.CreateQuery(fields: fields),
            GoogleVertexAIContracts8.ReasoningEngines.SandboxEnvironmentTemplates.Request.Create(
                createTime: createTime,
                customContainerEnvironment: customContainerEnvironment,
                defaultContainerEnvironment: defaultContainerEnvironment,
                displayName: displayName,
                egressControlConfig: egressControlConfig,
                ingressControlConfig: ingressControlConfig,
                name: name,
                state: state,
                updateTime: updateTime
            )
        )
    }
}
