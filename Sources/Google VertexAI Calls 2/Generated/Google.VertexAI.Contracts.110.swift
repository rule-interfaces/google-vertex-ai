public import Coder
public import Google_VertexAI_Calls_1
public import Google_VertexAI_Contracts_5
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types_2
public import IETF_RFC_3339

extension Google.VertexAI.Path.Project.Location.ReasoningEngine {
    public struct SandboxEnvironmentTemplates: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let reasoningEngineId: String
    }
}

extension Google.VertexAI.Path.Project.Location.ReasoningEngine {
    public var sandboxEnvironmentTemplates: Google.VertexAI.Path.Project.Location.ReasoningEngine.SandboxEnvironmentTemplates {
        .init(contract: contract, projectId: projectId, locationId: locationId, reasoningEngineId: reasoningEngineId)
    }
}

extension Google.VertexAI.Path.Project.Location.ReasoningEngine.SandboxEnvironmentTemplates {
    public func list(
        filter: String? = nil,
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        fields: String? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ListSandboxEnvironmentTemplatesResponse {
        try await self.contract.projects.locations.reasoningEngines.sandboxEnvironmentTemplates.list(
            projectId: self.projectId,
            locationId: self.locationId,
            reasoningEngineId: self.reasoningEngineId,
            GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironmentTemplates.Request.ListQuery(filter: filter, pageSize: pageSize, pageToken: pageToken, fields: fields)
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
        state: GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironmentTemplates.Request.Create.State? = nil,
        updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.reasoningEngines.sandboxEnvironmentTemplates.create(
            projectId: self.projectId,
            locationId: self.locationId,
            reasoningEngineId: self.reasoningEngineId,
            GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironmentTemplates.Request.CreateQuery(fields: fields),
            GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironmentTemplates.Request.Create(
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
